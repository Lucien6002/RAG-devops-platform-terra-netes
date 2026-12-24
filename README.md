# RAG sur la documentation Kubernetes et Terraform

Un assistant de questions-réponses (RAG) qui répond sur la documentation de Kubernetes et de Terraform en citant ses sources, déployé sur Google Kubernetes Engine (GKE) et surveillé avec une stack d'observabilité complète.

Le projet a deux objectifs : construire un RAG évalué avec des mesures chiffrées, et le faire tourner sur une plateforme DevOps reproductible (infrastructure en code, déploiement automatisé, supervision). Il est réalisé sans dépense : développement dans GitHub Codespaces, puis déploiement sur GCP en courtes sessions avec le crédit d'essai.

## Architecture

Une question suit quatre étapes : l'utilisateur interroge une API FastAPI, qui lance une recherche (sens et mots-clés, puis reranking) dans une base vectorielle, puis demande à un modèle de langage externe de rédiger la réponse avec ses sources. L'ingestion des documents alimente la base vectorielle hors ligne. L'ensemble tourne dans un cluster Kubernetes (kind en développement, GKE en production), avec Prometheus, Loki, OpenTelemetry et Grafana pour l'observabilité.

## Stack

| Couche | Outils |
| --- | --- |
| Application | Python, FastAPI |
| Recherche et évaluation | Base vectorielle, recherche hybride, reranking, évaluation chiffrée |
| Conteneurs et orchestration | Docker, Kubernetes (kind, GKE Autopilot) |
| Infrastructure | Terraform sur GCP |
| Automatisation | GitHub Actions, ArgoCD (GitOps) |
| Observabilité | Prometheus, Grafana, Loki, OpenTelemetry |

## Démarrer

Aucune installation locale n'est nécessaire : tout se fait dans GitHub Codespaces.

1. Sur la page du dépôt, cliquer sur **Code**, onglet **Codespaces**, puis **Create codespace on main**.
2. Attendre la fin de la construction de l'environnement (quelques minutes la première fois).
3. Dans le terminal, vérifier les outils :

   ```bash
   bash scripts/check-tools.sh
   ```

4. Arrêter le Codespace quand on ne l'utilise pas, pour économiser les heures gratuites.

## Structure du dépôt

| Dossier | Contenu |
| --- | --- |
| `.devcontainer/` | Environnement de développement (Codespaces) |
| `app/` | Application RAG (ingestion, recherche, API) |
| `k8s/` | Manifestes Kubernetes et charts |
| `terraform/` | Infrastructure GCP en code |
| `docs/` | Documentation et journal des décisions |
| `scripts/` | Scripts d'installation et de vérification |
| `.github/workflows/` | Pipelines GitHub Actions |

## Feuille de route

Chaque étape correspond à une issue du dépôt et se termine par un critère de passage validé avant de passer à la suivante.

1. Fondations : dépôt, devcontainer, structure du projet
2. Le RAG : ingestion, recherche hybride, API, évaluation chiffrée
3. Kubernetes : déploiement sur un cluster kind
4. Observabilité : métriques, logs, traces, SLO et alertes
5. Terraform et CI/CD : infrastructure GCP en code, pipeline, GitOps
6. Production et finition : déploiement sur GKE, test de chaos, post-mortem

Les choix techniques sont consignés dans [docs/decisions.md](docs/decisions.md).

## Licence

Le code est publié sous licence MIT (voir [LICENSE](LICENSE)). La documentation indexée par le RAG reste soumise à ses propres licences.
