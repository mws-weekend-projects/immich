#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -n $(git status --porcelain) ]]; then
  echo "Build requires a clean Git worktree" >&2
  exit 1
fi
if [[ $(node -p "require('./package.json').version") != 4.0.1 ]]; then
  echo "This build recipe requires Immich 4.0.1" >&2
  exit 1
fi
image=${1:-immich-server:mwa-v4.0.1}
base=ghcr.io/immich-app/immich-server@sha256:f77527b0defb6cb2a031913d654664096258383d80888cae77c15661b9593907
context=$(mktemp -d)
reference=
cleanup() {
  if [[ -n $reference ]]; then docker rm -f "$reference" >/dev/null 2>&1 || true; fi
  rm -rf "$context"
}
trap cleanup EXIT
corepack pnpm install --frozen-lockfile
corepack pnpm --filter @immich/sdk build
corepack pnpm --filter @immich/plugin-sdk build
docker pull "$base"
reference=$(docker create "$base")
rm -rf native/crates/native_core_node/dist
docker cp -L "$reference:/usr/src/app/server/node_modules/@immich/native-core/dist" native/crates/native_core_node/
docker rm "$reference" >/dev/null
reference=
corepack pnpm --filter immich build
corepack pnpm --filter immich-web build
cp -a server/dist "$context/server-dist"
cp -a web/build "$context/web-build"
cp mwa/Dockerfile "$context/Dockerfile"
docker build --build-arg "SOURCE_COMMIT=$(git rev-parse HEAD)" -t "$image" "$context"
