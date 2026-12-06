#!/usr/bin/env bash
# Construit le blog dans Docker puis le publie dans /var/www/html.
# Usage : ~/blog.just-go.dev/_docker/build.sh   (alias BU)
set -euo pipefail
SRC=/home/andykw/blog.just-go.dev
cd "$SRC"
# Reconstruit l image seulement si le Gemfile a changé (sinon cache Docker).
docker build -q -t blog-jekyll -f _docker/Dockerfile . >/dev/null
docker run --rm --user "$(id -u):$(id -g)" -v "$SRC":/site -e BUNDLE_GEMFILE=/gems/Gemfile \
  blog-jekyll bundle exec jekyll build --source /site --destination /site/_site
sudo mkdir -p /var/www/html/blog.just-go.dev
sudo rsync -a --delete "$SRC"/_site/ /var/www/html/blog.just-go.dev/
echo "Blog publié."
