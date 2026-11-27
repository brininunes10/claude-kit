#!/bin/sh
# Os extras que não estão no repositório (pesados): a música e os efeitos sonoros (assets/audio/bgm e sfx, ~37 MB) e as
# capturas do produto de exemplo do modelo Ink Press (template/public). Vêm do commit fixado do video-shotcraft.
#   sh .claude/skills/video-shotcraft/buscar-extras.sh
set -e
AQUI=$(cd "$(dirname "$0")" && pwd)
TMP=$(mktemp -d)
GIT_LFS_SKIP_SMUDGE=1 git clone -q --filter=blob:none --no-checkout https://github.com/Vincentwei1021/video-shotcraft "$TMP/r"
cd "$TMP/r" && git checkout -q 5a2e98d -- assets/audio template/public
cp -r assets/audio/bgm assets/audio/sfx "$AQUI/assets/audio/"
mkdir -p "$AQUI/template/public" && cp -r template/public/. "$AQUI/template/public/"
rm -rf "$TMP"
echo "extras do video-shotcraft prontos em $AQUI"
