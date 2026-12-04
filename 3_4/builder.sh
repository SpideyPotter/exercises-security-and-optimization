#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <github_repo> <docker_repo>"
    exit 1
fi

git_repo="$1"
docker_image="$2"

temp_dir=$(mktemp -d)

trap 'rm -rf "$temp_dir"' EXIT

git clone "https://github.com/$git_repo.git" "$temp_dir"

docker build -t "$docker_image" "$temp_dir"

printf '%s\n' "$DOCKER_PWD" | docker login \
    --username "$DOCKER_USER" \
    --password-stdin

docker push "$docker_image"
