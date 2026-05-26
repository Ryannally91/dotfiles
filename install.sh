#!/usr/bin/env bash
set -euo pipefail

echo "@springcare:registry=https://npm.pkg.github.com" >> ~/.npmrc
echo "//npm.pkg.github.com/:_authToken=$GITHUB_TOKEN" >> ~/.npmrc

npm install -g @springcare/ai-registry-cli

ai-registry add skill review-pr
ai-registry add skill pr-preflight
ai-registry add agent codebase-investigator
