# Journal des décisions

Une ligne par choix technique important, avec sa raison.

| Date | Décision | Raison |
| --- | --- | --- |
| 2026-12-03 | Développer dans GitHub Codespaces avec un cluster kind, et ne déployer sur GCP que par courtes sessions | Aucun stockage local, aucune dépense : le quota gratuit de Codespaces suffit pour le développement |
| 2026-12-03 | Ouvrir le compte d'essai GCP seulement à l'étape 5 | Les 90 jours de l'essai démarrent à l'inscription et ne se prolongent pas |
| 2026-12-24 | Corpus : documentation de Kubernetes et de Terraform | Public, utile pour un profil DevOps, et vérifiable par un recruteur |
| 2026-12-24 | Modèle de langage : API externe | Pas de GPU sur l'essai GCP ; meilleure qualité qu'un petit modèle sur CPU |
| 2026-12-24 | Licence MIT pour le code | Licence courante en open source, adaptée à un projet de portfolio |
| 2026-12-24 | Branche `main` protégée : pull request et 1 approbation obligatoires | Chaque changement est relu par l'autre personne du projet |
