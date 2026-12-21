#!/bin/bash
set -e

IMAGE_TAG="${1:?Usage: ./scripts/gitops-bump.sh <new-image-tag>}"

FILE="deploy/deployment.yaml"

sed -i "s|image: .*|image: hqyyam-rgb/ai381-lab5:${IMAGE_TAG}|" "$FILE"

git add "$FILE"
git commit -m "GitOps: update image to ${IMAGE_TAG}"
git push