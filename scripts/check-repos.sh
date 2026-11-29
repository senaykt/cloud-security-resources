#!/usr/bin/env bash
# Verifica os repositórios GitHub listados no README (exceto a seção "Legado"):
# falha se algum estiver arquivado, inexistente ou sem commits no branch
# principal há mais de STALE_DAYS dias. Requer `gh` autenticado (GH_TOKEN).
set -euo pipefail

README="${1:-README.md}"
STALE_DAYS="${STALE_DAYS:-548}" # ~18 meses
cutoff=$(date -u -d "-${STALE_DAYS} days" +%Y-%m-%d)

repos=$(sed '/^## Legado/,$d' "$README" \
  | grep -oE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
  | sed -E 's#https://github\.com/##; s#\.git$##' \
  | sort -fu)

problems=()
while read -r repo; do
  [ -z "$repo" ] && continue
  if ! info=$(gh api "repos/$repo" --jq '[.full_name, .archived, .default_branch] | @tsv' 2>/dev/null); then
    problems+=("| $repo | não encontrado |")
    continue
  fi
  IFS=$'\t' read -r full archived branch <<<"$info"
  [ "${full,,}" != "${repo,,}" ] && problems+=("| $repo | redireciona para $full (atualizar link) |")
  [ "$archived" = "true" ] && problems+=("| $full | arquivado |")
  last=$(gh api "repos/$full/commits?sha=$branch&per_page=1" --jq '.[0].commit.committer.date[0:10]')
  [[ "$last" < "$cutoff" ]] && problems+=("| $full | sem commits desde $last |")
done <<<"$repos"

total=$(grep -c . <<<"$repos")
{
  echo "## Verificação de repositórios"
  echo
  echo "$total repositórios verificados (limite: commits após $cutoff)."
  if [ ${#problems[@]} -gt 0 ]; then
    echo
    echo "| Repositório | Problema |"
    echo "| --- | --- |"
    printf '%s\n' "${problems[@]}"
  fi
} | tee -a "${GITHUB_STEP_SUMMARY:-/dev/null}"

[ ${#problems[@]} -eq 0 ]
