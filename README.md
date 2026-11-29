# Cloud Security – Ferramentas e Recursos

Neste repositório você encontrará uma curadoria de links e recursos recomendados para se manter atualizado sobre **tendências, boas práticas e ferramentas de segurança em nuvem (Cloud Security)**, com foco principal em **AWS**.

O objetivo principal desta seleção é reunir **ferramentas ativamente mantidas e atualizadas**, evitando projetos obsoletos. Em segurança em nuvem, é essencial acompanhar continuamente as melhores práticas e a evolução do cenário de ameaças.

### Critérios de curadoria

- **Open source em primeiro lugar.** Serviços e ferramentas nativas dos provedores só entram quando são essenciais e não estão bem cobertos pela documentação oficial.
- **Manutenção ativa.** Projetos sem commits no branch principal há mais de **18 meses** são movidos para [Legado](#legado-e-descontinuados) ou removidos. A falta de commits é um sinal, não uma prova: a decisão final é sempre uma revisão humana.
- **Verificação automática.** Uma GitHub Action semanal verifica links quebrados, repositórios arquivados e projetos parados.
- **Última revisão manual:** 29/11/2026.

> [!WARNING]
> As ferramentas ofensivas listadas aqui devem ser usadas **somente** em ambientes próprios, laboratórios ou com **autorização formal e por escrito**. Na AWS, consulte também a [política de testes de intrusão](https://aws.amazon.com/security/penetration-testing/).

---

## Sumário

- [Kit mínimo por cenário](#kit-mínimo-por-cenário)
- [Cloud Security Posture Management (CSPM)](#cloud-security-posture-management-cspm)
- [Inventário e grafo de ativos](#inventário-e-grafo-de-ativos)
- [IAM, privilege escalation e menor privilégio](#iam-privilege-escalation-e-menor-privilégio)
- [Guardrails, data perimeter e arquitetura](#guardrails-data-perimeter-e-arquitetura)
- [Segurança de dados (S3 e KMS)](#segurança-de-dados-s3-e-kms)
- [Cloud Pentesting Tools](#cloud-pentesting-tools)
- [Emulação de adversário e validação de detecções](#emulação-de-adversário-e-validação-de-detecções)
- [Detecção e threat hunting](#detecção-e-threat-hunting)
- [Resposta a incidentes (IR)](#resposta-a-incidentes-ir)
- [Kubernetes e EKS](#kubernetes-e-eks)
- [Infrastructure as Code (IaC) Security](#infrastructure-as-code-iac-security)
- [CI/CD, supply chain e segredos](#cicd-supply-chain-e-segredos)
- [Segurança de IA e LLMs](#segurança-de-ia-e-llms)
- [Cloud Pentesting Labs](#cloud-pentesting-labs)
- [Pesquisa e atualização contínua](#pesquisa-e-atualização-contínua)
- [Legado e descontinuados](#legado-e-descontinuados)

---

## Kit mínimo por cenário

Ponto de partida para quem não sabe por onde começar. Cada ferramenta está detalhada nas seções abaixo.

| Cenário | Kit sugerido |
| --- | --- |
| Auditar uma conta AWS nova | Prowler + Cloudsplaining + iam-lens |
| Pentest autorizado em AWS | CloudFox + Pacu + pathfinding.cloud |
| Resposta a incidente em AWS | Invictus-AWS + Suzaku + TrailDiscover |
| Validar se as detecções funcionam | Stratus Red Team + Grimoire + Threatest |
| Revisar um pipeline com acesso à AWS | zizmor + TruffleHog + Pike |
| Auditar um cluster EKS | Kubescape + Managed Kubernetes Auditing Toolkit + KubeHound |

---

## Cloud Security Posture Management (CSPM)

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Prowler](https://github.com/prowler-cloud/prowler) | Multi | Ferramenta open source para avaliações de segurança, auditorias, resposta a incidentes, compliance, monitoramento contínuo, hardening e prontidão forense em AWS, Azure, GCP e Kubernetes |
| [CloudSploit](https://github.com/aquasecurity/cloudsploit) | Multi | Projeto open source da Aqua para detecção de riscos de segurança em contas de infraestrutura em nuvem, incluindo AWS, Microsoft Azure, GCP, OCI e GitHub |
| [Cloud Custodian](https://github.com/cloud-custodian/cloud-custodian/) | Multi | Engine de regras para segurança, governança e otimização de custos em nuvem, utilizando uma DSL em YAML para consultar, filtrar e executar ações em recursos |
| [ElectricEye](https://github.com/jonrau1/ElectricEye) | Multi | Ferramenta CLI em Python para gerenciamento de ativos, postura de segurança e monitoramento de superfície de ataque em ambientes multi-cloud e SaaS |
| [Steampipe AWS Compliance](https://github.com/turbot/steampipe-mod-aws-compliance) | AWS | Mod do Powerpipe (com dados do Steampipe) com controles e benchmarks completos de compliance (CIS, PCI, NIST, HIPAA, entre outros) para contas AWS |
| [CloudRec](https://github.com/antgroup/CloudRec) | Multi | Plataforma open source de CSPM multi-cloud com framework escalável de coleta de ativos e engine de regras baseada em OPA |
| [Paladin Cloud CE](https://github.com/PaladinCloud/CE) | Multi | Plataforma open source de cloud security para descoberta de ativos, visualização de controles e monitoramento de riscos, vulnerabilidades e misconfigurations em ambientes multi-cloud e híbridos |
| [cnspec](https://github.com/mondoohq/cnspec) | Multi | Ferramenta open source de segurança e compliance cloud-native para avaliar vulnerabilidades e misconfigurations em cloud, Kubernetes, containers, SaaS, APIs e IaC |

---

## Inventário e grafo de ativos

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Cartography](https://github.com/cartography-cncf/cartography) | Multi | Projeto da CNCF que consolida ativos de infraestrutura e seus relacionamentos em um grafo (Neo4j), útil para análise de exposição e caminhos de acesso |
| [CloudQuery](https://github.com/cloudquery/cloudquery) | Multi | Plataforma de integração que extrai configurações de cloud e SaaS para bancos SQL, servindo de base para inventário, consultas e políticas de segurança |
| [Komiser](https://github.com/mlabouardy/komiser) | Multi | Inspetor open source de ambientes em nuvem, com foco em inventário de recursos e custos |
| [aws-list-resources](https://github.com/welldone-cloud/aws-list-resources) | AWS | Listagem de recursos AWS por conta e região |

---

## IAM, privilege escalation e menor privilégio

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [pathfinding.cloud](https://pathfinding.cloud) | AWS | Base de conhecimento aberta, mantida pela Datadog, com caminhos de privilege escalation em IAM, incluindo pré-requisitos, exploração e detecção de cada caminho |
| [iam-lens](https://github.com/act-security-labs/iam-lens) | AWS | Avaliação de permissões efetivas em contas e organizações AWS, considerando SCPs, RCPs, políticas de recurso e permission boundaries |
| [iam-collect](https://github.com/act-security-labs/iam-collect) | AWS | Coleta de políticas IAM e de recursos de contas e organizações AWS para análise offline; fonte de dados do iam-lens |
| [Cloudsplaining](https://github.com/salesforce/cloudsplaining) | AWS | Avaliação de políticas IAM da AWS, identificando violações de least privilege e gerando relatórios priorizados |
| [Policy Sentry](https://github.com/salesforce/policy_sentry) | AWS | Geração de políticas IAM de menor privilégio, com escopo por ARN, a partir de templates simples em YAML |
| [iamlive](https://github.com/iann0036/iamlive) | AWS | Gera políticas IAM a partir das chamadas reais feitas pelo AWS CLI ou SDKs, servindo de base para políticas de menor privilégio |
| [IAMActionHunter](https://github.com/RhinoSecurityLabs/IAMActionHunter) | AWS | Consulta de ações IAM para investigar manualmente permissões com potencial ofensivo ou de privilege escalation |

---

## Guardrails, data perimeter e arquitetura

| Recurso | Cloud | Descrição |
| --- | --- | --- |
| [Data Perimeter Policy Examples](https://github.com/aws-samples/data-perimeter-policy-examples) | AWS | Exemplos de SCPs, RCPs, políticas de recurso e de VPC endpoint para implementar um data perimeter (identidades confiáveis, recursos confiáveis e redes esperadas) |
| [Service Control Policy Examples](https://github.com/aws-samples/service-control-policy-examples) | AWS | Coleção de SCPs de exemplo para guardrails preventivos em AWS Organizations |
| [Resource Control Policy Examples](https://github.com/aws-samples/resource-control-policy-examples) | AWS | Coleção de RCPs de exemplo para restringir o acesso a recursos da organização, inclusive por identidades externas |
| [AWS SRA Examples](https://github.com/aws-samples/aws-security-reference-architecture-examples) | AWS | Código de referência (CloudFormation e Terraform) para implementar a AWS Security Reference Architecture em ambientes multi-account |
| [wut.dev](https://wut.dev/) | AWS | Navegador client-side para AWS Organizations e SCPs |
| [threat-composer](https://github.com/awslabs/threat-composer) | Agnóstico | Ferramenta para threat modeling estruturado, registrando ameaças, mitigações e premissas |

---

## Segurança de dados (S3 e KMS)

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [YES3 Scanner](https://github.com/FogSecurity/yes3-scanner) | AWS | Scanner de segurança para Amazon S3 com foco em controle de acesso e proteção contra ransomware |
| [Finders Keypers](https://github.com/FogSecurity/finders-keypers) | AWS | Análise de uso de chaves AWS KMS e avaliação de blast radius |
| [s3mbura](https://github.com/0xs3n4/s3mbura) | AWS | Auditor de segurança focado em Amazon S3: varredura de todos os sub-recursos do bucket, mapeamento de acesso efetivo, recuperação de versões deletadas e verificação de segredos vazados (projeto do mantenedor deste repositório) |

---

## Cloud Pentesting Tools

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [CloudFox](https://github.com/BishopFox/cloudfox) | AWS, Azure, GCP | Automação de reconhecimento e consciência situacional para testes de intrusão em ambientes cloud |
| [Pacu](https://github.com/RhinoSecurityLabs/pacu) | AWS | Framework de exploração voltado para testes de segurança em ambientes Amazon Web Services |
| [cloud_enum](https://github.com/initstring/cloud_enum) | AWS, Azure, GCP | Ferramenta OSINT multi-cloud para enumeração de recursos públicos (buckets, storages e aplicações) |
| [S3Scanner](https://github.com/sa7mon/s3scanner) | AWS e compatíveis | Scanner para identificar buckets S3 e outros storages compatíveis expostos ou mal configurados |
| [quiet-riot](https://github.com/righteousgambit/quiet-riot) | AWS, Azure, GCP | Enumeração não autenticada de contas, roles e usuários válidos |
| [CloudPEASS](https://github.com/peass-ng/CloudPEASS) | AWS, Azure, GCP | Conjunto de scripts para descoberta de permissões e privilege escalation |
| [Halberd](https://github.com/vectra-ai-research/Halberd) | Multi | Ferramenta de ataque multi-cloud para avaliação proativa de defesas em Entra ID, M365, Azure e AWS |
| [ROADtools](https://github.com/dirkjanm/ROADtools) | Azure | Framework para interação com Entra ID (Azure AD), incluindo enumeração e troca de tokens |
| [findmytakeover](https://github.com/anirudhbiyani/findmytakeover) | Multi | Detecção de domínios pendentes (dangling domains) suscetíveis a subdomain takeover |

---

## Emulação de adversário e validação de detecções

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Stratus Red Team](https://github.com/DataDog/stratus-red-team/) | AWS, Azure, GCP, K8s | Emulação granular de técnicas ofensivas em nuvem, inspirado no Atomic Red Team |
| [Grimoire](https://github.com/DataDog/grimoire) | AWS | Executa técnicas do Stratus Red Team e captura os eventos do CloudTrail gerados por cada uma, servindo de base para escrever e validar detecções |
| [Threatest](https://github.com/DataDog/threatest) | Agnóstico | Framework em Go para testes ponta a ponta de detecções: executa a técnica e verifica se o alerta esperado foi gerado |

---

## Detecção e threat hunting

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Sigma](https://github.com/SigmaHQ/sigma) | Agnóstico | Formato aberto de regras de detecção independente de SIEM, com regras prontas para CloudTrail, Azure, GCP e Kubernetes |
| [TrailAlerts](https://github.com/adanalvarez/TrailAlerts) | AWS | Ferramenta serverless nativa da AWS para detecção de eventos do CloudTrail baseada em regras Sigma |
| [TrailDiscover](https://github.com/adanalvarez/TrailDiscover) | AWS | Catálogo pesquisável de eventos do CloudTrail associados a técnicas e incidentes reais, com referências |
| [Suzaku](https://github.com/Yamato-Security/suzaku) | AWS | Threat hunting e geração rápida de timelines forenses para logs em nuvem, com suporte a detecções Sigma em CloudTrail |
| [CloudGrappler](https://github.com/Permiso-io-tools/CloudGrappler) | AWS, Azure | Threat hunting em logs cloud com consultas baseadas em TTPs de atores conhecidos |
| [aws-summarize-account-activity](https://github.com/welldone-cloud/aws-summarize-account-activity) | AWS | Análise de dados do CloudTrail para resumir atividades recentes de identidades IAM |

---

## Resposta a incidentes (IR)

| Recurso | Cloud | Descrição |
| --- | --- | --- |
| [Invictus-AWS](https://github.com/invictus-ir/Invictus-AWS) | AWS | Enumeração, aquisição e análise de dados de ambientes AWS para resposta a incidentes |
| [AWS Incident Response Playbooks](https://github.com/aws-samples/aws-incident-response-playbooks) | AWS | Playbooks para cenários comuns de incidentes na AWS, como credenciais IAM comprometidas, acesso indevido a dados em S3 e ransomware |

> Para timelines e hunting durante a investigação, veja também Suzaku e TrailDiscover em [Detecção e threat hunting](#detecção-e-threat-hunting).

---

## Kubernetes e EKS

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Kubescape](https://github.com/kubescape/kubescape) | K8s | Kubernetes Security Posture Management: avalia clusters, manifests e Helm charts contra frameworks como NSA-CISA, MITRE ATT&CK e CIS |
| [kube-bench](https://github.com/aquasecurity/kube-bench) | K8s | Verifica nós Kubernetes contra o CIS Kubernetes Benchmark, incluindo perfil específico para EKS |
| [Managed Kubernetes Auditing Toolkit](https://github.com/DataDog/managed-kubernetes-auditing-toolkit) | EKS | Auditoria específica de EKS: mapeia relações entre service accounts e roles IAM (IRSA e Pod Identity), testa acesso ao IMDS e procura segredos em definições de pods |
| [KubeHound](https://github.com/DataDog/KubeHound) | K8s | Modela o cluster como grafo para identificar caminhos de ataque até o comprometimento de nós e do cluster |
| [Falco](https://github.com/falcosecurity/falco) | K8s | Detecção de ameaças em runtime para hosts, containers e Kubernetes, baseada em syscalls e eBPF |
| [Tetragon](https://github.com/cilium/tetragon) | K8s | Observabilidade de segurança e enforcement em runtime baseados em eBPF |
| [Kyverno](https://github.com/kyverno/kyverno) | K8s | Policy as code nativo de Kubernetes para validar, modificar e gerar recursos no admission |
| [Peirates](https://github.com/inguardians/peirates) | K8s | Pentest de Kubernetes: escalonamento a partir de um pod comprometido, roubo de tokens de service account e movimentação lateral |

---

## Infrastructure as Code (IaC) Security

| Ferramenta | Cloud | Descrição |
| --- | --- | --- |
| [Checkov](https://github.com/bridgecrewio/checkov) | Multi | Prevenção de misconfigurations e detecção de vulnerabilidades em IaC durante o build |
| [Trivy](https://github.com/aquasecurity/trivy) | Multi | Scanner versátil para vulnerabilidades, segredos e misconfigurations em imagens, repositórios, Kubernetes e infraestrutura como código (sucessor do tfsec) |
| [KICS](https://github.com/Checkmarx/kics) | Multi | Scanner de vulnerabilidades, compliance e misconfigurations em infraestrutura como código |
| [Conftest](https://github.com/open-policy-agent/conftest) | Agnóstico | Testes de políticas com OPA/Rego em arquivos de configuração estruturados, incluindo Terraform, Kubernetes e Serverless |
| [cdk-nag](https://github.com/cdklabs/cdk-nag) | AWS | Validação de boas práticas em aplicações AWS CDK |
| [terraform-iam-policy-validator](https://github.com/awslabs/terraform-iam-policy-validator) | AWS | Validação de políticas IAM definidas em templates Terraform |
| [Pike](https://github.com/JamesWoolfenden/pike) | AWS, Azure, GCP | Identifica as permissões IAM necessárias para aplicar um código Terraform, permitindo roles de deploy com menor privilégio |
| [tfprovidercheck](https://github.com/suzuki-shunsuke/tfprovidercheck) | Agnóstico | CLI para prevenção de execução de providers Terraform maliciosos |

---

## CI/CD, supply chain e segredos

Pipelines com acesso à cloud (trust OIDC mal configurado, chaves estáticas vazadas) estão entre as principais portas de entrada em ambientes AWS.

| Ferramenta | Plataforma | Descrição |
| --- | --- | --- |
| [zizmor](https://github.com/zizmorcore/zizmor) | GitHub Actions | Análise estática de workflows: template injection, permissões excessivas, credenciais persistidas e outros problemas |
| [poutine](https://github.com/boostsecurityio/poutine) | CI/CD | Detecção de misconfigurations e vulnerabilidades em pipelines de GitHub Actions, GitLab CI, Azure DevOps e outros |
| [Gato-X](https://github.com/AdnaneKhan/gato-x) | GitHub Actions | Ferramenta ofensiva para enumeração e exploração de GitHub Actions em escala, como self-hosted runners e pwn requests |
| [TruffleHog](https://github.com/trufflesecurity/trufflehog) | Agnóstico | Descoberta de segredos em repositórios, buckets e outras fontes, com verificação ativa se a credencial (inclusive chaves AWS) ainda é válida |
| [Gitleaks](https://github.com/gitleaks/gitleaks) | Agnóstico | Detecção de segredos em repositórios Git e arquivos, ideal para pre-commit e CI |

---

## Segurança de IA e LLMs

O uso de credenciais roubadas para consumir modelos (LLMjacking, por exemplo no Amazon Bedrock) já é um padrão de ataque conhecido. O Prowler possui checks específicos de Bedrock.

| Ferramenta | Alvo | Descrição |
| --- | --- | --- |
| [promptfoo](https://github.com/promptfoo/promptfoo) | Aplicações LLM | Testes, avaliação e red teaming de aplicações LLM (prompt injection, jailbreak, vazamento de dados), integrável ao CI |
| [garak](https://github.com/NVIDIA/garak) | Modelos LLM | Scanner de vulnerabilidades em LLMs com sondas para jailbreak, prompt injection, vazamento de dados e outros comportamentos indesejados |
| [agent-scan](https://github.com/snyk/agent-scan) | Agentes e MCP | Análise de agentes e servidores MCP contra tool poisoning, prompt injection e fluxos perigosos entre ferramentas (antigo mcp-scan) |
| [ModelScan](https://github.com/protectai/modelscan) | Arquivos de modelo | Detecta código malicioso serializado em arquivos de modelo (Pickle, H5, SavedModel) antes de carregá-los |

---

## Cloud Pentesting Labs

| Laboratório | Cloud | Descrição |
| --- | --- | --- |
| [flAWS](http://flaws.cloud) | AWS | Desafios clássicos sobre erros comuns de configuração em AWS |
| [flAWS 2](http://flaws2.cloud) | AWS | Continuação do flAWS, com trilhas separadas para ataque e defesa |
| [CloudGoat](https://github.com/RhinoSecurityLabs/cloudgoat) | AWS | Plataforma “vulnerable by design” da Rhino Security Labs para treinamento prático em cenários de ataque e defesa na AWS |
| [CloudFoxable](https://github.com/BishopFox/cloudfoxable) | AWS | CTF montado via Terraform para aprender a encontrar caminhos de ataque com o CloudFox |
| [AWSGoat](https://github.com/ine-labs/AWSGoat) | AWS | Infraestrutura AWS intencionalmente vulnerável para treinamento |
| [iam-vulnerable](https://github.com/BishopFox/iam-vulnerable) | AWS | Playground de privilege escalation em IAM utilizando Terraform |
| [Big IAM Challenge (Wiz)](https://bigiamchallenge.com/challenge/1) | AWS | Desafios práticos para testar habilidades em segurança de IAM |
| [EKS Cluster Games (Wiz)](https://eksclustergames.com) | EKS | CTF de segurança em Kubernetes e EKS |
| [Kubernetes Goat](https://github.com/madhuakula/kubernetes-goat) | K8s | Cluster Kubernetes intencionalmente vulnerável para aprendizado |
| [Cloud Hunting Games](https://www.cloudhuntinggames.com) | AWS | CTF focado em Incident Response em ambientes cloud |
| [Pwned Labs](https://pwnedlabs.io) | Multi | Laboratórios de Cloud Red Team e Blue Team em AWS, Azure e GCP (gratuitos e pagos) |
| [cloudbreachsim](https://cloudbreachsim.senayakut.com/) | Multi | Simulador interativo de cenários de ataque e defesa em nuvem |

---

## Pesquisa e atualização contínua

| Fonte | Tipo | Descrição |
| --- | --- | --- |
| [Hacking the Cloud](https://github.com/Hacking-the-Cloud/hackingthe.cloud) | Base de conhecimento | Enciclopédia de técnicas ofensivas e defensivas em tecnologias cloud-native |
| [HackTricks Cloud](https://cloud.hacktricks.wiki) | Base de conhecimento | Técnicas de pentest e privilege escalation em AWS, Azure, GCP, Kubernetes e CI/CD |
| [MITRE ATT&CK – Cloud Matrix](https://attack.mitre.org/matrices/enterprise/cloud/) | Framework | Táticas e técnicas de adversários em ambientes cloud e SaaS |
| [AWS Customer Security Incidents](https://github.com/ramimac/aws-customer-security-incidents) | Catálogo | Incidentes públicos envolvendo clientes AWS, com as técnicas utilizadas e referências |
| [CloudVulnDB](https://www.cloudvulndb.org) | Catálogo | Base aberta de vulnerabilidades e falhas de segurança em provedores cloud |
| [Datadog Security Labs](https://securitylabs.datadoghq.com) | Pesquisa | Pesquisas sobre IAM, Kubernetes e ameaças reais em cloud |
| [fwd:cloudsec](https://fwdcloudsec.org) | Conferência | Conferência técnica dedicada a segurança em cloud, com palestras gravadas |
| [tl;dr sec](https://tldrsec.com) | Newsletter | Curadoria semanal de pesquisas e ferramentas de segurança, com seção dedicada a cloud |
| [CloudSecList](https://cloudseclist.com) | Newsletter | Newsletter semanal focada em segurança cloud |

---

## Legado e descontinuados

Mantidos aqui apenas como referência histórica. **Não recomendados para novas implementações.**

| Ferramenta | Situação | Alternativa recomendada |
| --- | --- | --- |
| [tfsec](https://github.com/aquasecurity/tfsec) | A Aqua orienta a migração para o Trivy; sem commits desde mai/2025 | Trivy |
| [Terrascan](https://github.com/tenable/terrascan) | Repositório arquivado em nov/2025 | Checkov, KICS ou Trivy |
| [PMapper](https://github.com/nccgroup/pmapper) | Sem commits desde fev/2022; não conhece ações IAM criadas depois disso | iam-lens + pathfinding.cloud |
| [ScoutSuite](https://github.com/nccgroup/ScoutSuite) | Sem commits desde mai/2024 | Prowler |

---

## Contribuições

Contribuições são bem-vindas.

Caso conheça ferramentas relevantes, ativamente mantidas e alinhadas aos [critérios de curadoria](#critérios-de-curadoria), sinta-se à vontade para abrir um Pull Request. Ao sugerir uma ferramenta, informe a categoria, a(s) cloud(s) suportada(s) e, se for ofensiva, deixe isso claro na descrição.

---

## Créditos e Referências

Este repositório é um **fork e adaptação** de um projeto open source originalmente mantido pela comunidade internacional de Cloud Security.

Repositório original:
- Cloud Security Resources (versão em inglês)
- Link: https://github.com/senaykt/cloud-security-resources

O conteúdo original serviu como base conceitual e estrutural para este trabalho.  
As descrições herdadas foram **traduzidas, revisadas e adaptadas para português**, com ajustes de linguagem para um contexto **técnico, profissional e corporativo**. A partir da revisão de novembro de 2026, a lista foi reorganizada, teve projetos descontinuados removidos e foi ampliada com ferramentas e categorias que não constam no original.

Todo o crédito pelo levantamento inicial das ferramentas pertence aos autores e contribuidores do repositório original.

Este fork segue os princípios de colaboração open source e tem como objetivo **expandir o acesso ao conhecimento em Cloud Security para a comunidade de língua portuguesa**.
