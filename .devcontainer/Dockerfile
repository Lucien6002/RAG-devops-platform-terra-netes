FROM mcr.microsoft.com/devcontainers/python:1-3.12-bookworm

# L'image de base contient un dépôt apt de Yarn dont la clé de signature n'est
# plus valide : apt-get update échoue et bloque l'installation des features.
# On supprime ce dépôt, dont on n'a pas besoin dans ce projet.
RUN grep -rl "dl.yarnpkg.com" /etc/apt/sources.list.d 2>/dev/null | xargs -r rm -f
