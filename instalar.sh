#!/bin/sh
# Instala o kit nesta máquina: as skills em ~/.claude/skills, os plugins em ~/.claude/settings.json e as preferências
# em ~/.claude/CLAUDE.md. Pode correr-se várias vezes (substitui as skills do kit e não duplica nada).
#   sh instalar.sh            (a partir de uma cópia do repositório)
# No arranque das sessões na nuvem corre sozinho (script de configuração do ambiente; ver KIT.md).
set -e
AQUI=$(cd "$(dirname "$0")" && pwd)
DEST="$HOME/.claude"
mkdir -p "$DEST/skills"

# 1) skills: cada pasta de skills/ vai para ~/.claude/skills/<nome> (a versão do kit substitui a que lá estiver)
n=0
for d in "$AQUI"/skills/*/; do
  nome=$(basename "$d")
  rm -rf "$DEST/skills/$nome"
  cp -R "$d" "$DEST/skills/$nome"
  n=$((n + 1))
done

# 1b) o kit partilhado das skills de animação para reels (graph, map-route, breakdown…): procuram-no em ~/.claude/kit
rm -rf "$DEST/kit"
cp -R "$AQUI/animation-kit" "$DEST/kit"

# 2) plugins: junta os marketplaces e os plugins de plugins.json ao ~/.claude/settings.json (sem apagar o que lá está)
python3 - "$AQUI/plugins.json" "$DEST/settings.json" <<'PY'
import json, os, sys
kit = json.load(open(sys.argv[1]))
caminho = sys.argv[2]
atual = json.load(open(caminho)) if os.path.exists(caminho) else {}
for chave in ("extraKnownMarketplaces", "enabledPlugins"):
    atual.setdefault(chave, {}).update(kit.get(chave, {}))
json.dump(atual, open(caminho, "w"), indent=2, ensure_ascii=False)
PY

# 3) preferências: o bloco de preferencias.md entra no ~/.claude/CLAUDE.md entre marcas (substituído a cada instalação)
python3 - "$AQUI/preferencias.md" "$DEST/CLAUDE.md" <<'PY'
import os, re, sys
bloco = open(sys.argv[1]).read().strip()
caminho = sys.argv[2]
atual = open(caminho).read() if os.path.exists(caminho) else ""
ini, fim = "<!-- claude-kit: início -->", "<!-- claude-kit: fim -->"
atual = re.sub(re.escape(ini) + r".*?" + re.escape(fim) + r"\n?", "", atual, flags=re.S).rstrip()
open(caminho, "w").write((atual + "\n\n" if atual else "") + ini + "\n" + bloco + "\n" + fim + "\n")
PY

echo "claude-kit: $n skills, plugins e preferências instalados em $DEST"
