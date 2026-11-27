# claude-kit

Tudo o que se juntou nas sessões do Claude Code do Mealheiro, pronto para qualquer projeto novo: **82 skills**, **4 plugins**,
as preferências de trabalho e a lista dos repositórios, bibliotecas e programas que já vimos.

## Como se usa

**Sozinho, em todas as sessões na nuvem (o normal).** O script de configuração do ambiente (claude.ai → Claude Code →
ambiente "Default" → Setup script) tem estas linhas, que correm antes de cada sessão começar:

```sh
git clone -q --depth 1 https://github.com/brininunes10/claude-kit /tmp/claude-kit && sh /tmp/claude-kit/instalar.sh
```

Numa sessão nova, as skills já aparecem na lista e os plugins são propostos para instalar (aceitar).

**À mão** (no Mac, ou se o ambiente ainda não tiver as linhas acima): pedir ao Claude
"instala o claude-kit (github.com/brininunes10/claude-kit)", ou correr as mesmas duas linhas no terminal. Instalado a meio
de uma sessão, o que for novo pode só aparecer na sessão seguinte.

**O que o `instalar.sh` faz** (pode correr-se várias vezes):
1. copia cada pasta de `skills/` para `~/.claude/skills/` (skills do utilizador: valem em qualquer repositório);
2. copia `animation-kit/` para `~/.claude/kit` (o que as skills `graph`, `map-route`, `breakdown`… usam);
3. junta os marketplaces e plugins de `plugins.json` ao `~/.claude/settings.json`;
4. põe `preferencias.md` no `~/.claude/CLAUDE.md` (português de Portugal, "Podes abrir" antes dos PR, nada pessoal nos repositórios…).

**Para acrescentar ou mudar uma skill:** pô-la em `skills/<nome>/` (com o `SKILL.md` e o `LICENSE`), juntar uma linha à tabela
abaixo e fazer commit. A próxima sessão já a traz.

## Plugins (`plugins.json`)

| Plugin | De onde | Para quê |
|---|---|---|
| `superpowers` | [obra/superpowers](https://github.com/obra/superpowers) | método de trabalho: ideia → plano → testes primeiro → revisão |
| `codex` | [openai/codex-plugin-cc](https://github.com/openai/codex-plugin-cc) | `/codex:review` e `/codex:adversarial-review` (revisão pela OpenAI); precisa de `/codex:setup`, de sessão iniciada (`!codex login --device-auth`) e de `api.openai.com` na rede |
| `genjutsu` | [AThevon/genjutsu](https://github.com/AThevon/genjutsu) | `/genjutsu:cast` (movimento), `/genjutsu:paint` (assinatura visual), `/genjutsu:bunshin` |
| `hyperframes` | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | vídeos a partir de HTML (legendas, voz, animações GSAP) |

## Skills por tema

- **Design e interface:** `web-design-guidelines`, `redesign-existing-projects`, `taste-skill`, `ui-ux-pro-max`, `impeccable`,
  `design-dna`, `diagram-design`, `emil-design-eng`, `apple-design`, `mobile-native`, `break-ui`, `prototype`.
- **Animação:** `animate`, `improve-animations`, `find-animation-opportunities`, `animation-performance`, `animation-vocabulary`,
  `review-animations`, `motion-design`, `gsap-*` (8), `threejs-*` (13).
- **Vídeo:** `video-shotcraft`, `remotion-*` (13), `hyperframes`, `video-to-skill`; para reels sem filmagens: `graph`,
  `map-route`, `breakdown`, `minimalistic-graphics`, `stick-figure`, `zach-d-films`.
- **Escrita e Instagram:** `humanizer`, `instagram-marketing`, `ig-*` (9). Atenção: `instagram-marketing/references/voice-profile.md`
  é a voz do Mealheiro; para outra marca, escrever uma nova.
- **Código e método:** `ponytail` (+5: a alteração mais pequena que resolve), `grilling` (pôr um plano à prova),
  `find-skills` (procurar mais skills: `npx skills find <termo>`), `agent-browser` (controlar um browser).

Nota: `diagram-design/references/style-guide.md` traz as cores do Mealheiro como exemplo; num projeto novo, trocar.
Ficou de fora a `scenario-kinetic-film` (veio num zip sem licença): continua só no repositório do Mealheiro.

## De onde vem cada skill

| Pasta | De onde vem | Para quê |
|---|---|---|
| `web-design-guidelines/` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) (`skills/web-design-guidelines`, commit `063bee9`); `regras.md` é o `command.md` de [vercel-labs/web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) (commit `434b7f9`), para usar se não houver internet | revisão de acessibilidade, foco, formulários, animação, tipografia, toque e modo escuro |
| `redesign-existing-projects/` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) (`skills/redesign-skill`, commit `f624f37`) | auditoria visual de um ecrã existente (o que parece genérico, estados em falta) |
| `emil-design-eng/` e `review-animations/` → também `animate/`, `improve-animations/`, `find-animation-opportunities/`, `animation-performance/`, `animation-vocabulary/`, `apple-design/`, `mobile-native/`, `break-ui/`, `prototype/` | [emilkowalski/skills](https://github.com/emilkowalski/skills) (commit `2d22863`) | criar e rever animações, nomes dos efeitos, desempenho; `mobile-native` (a app parecer instalada no telemóvel: 100vh, zoom nos campos, notch); `break-ui` (testar um ecrã com dados extremos); `prototype` (várias versões de um elemento para escolher) |
| `taste-skill/` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) (`skills/taste-skill`, commit `12af471`, atualizado a 4/11) | `design-taste-frontend` (tasteskill v2): direção de arte para páginas públicas e ecrãs ("não parecer feito por IA"), com uma biblioteca de direções, paletas e secções e um inspetor no browser (`scripts/inspect.mjs`) |
| `ui-ux-pro-max/` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (commit `d14efff`, sem `scripts/tests` nem `validate_data.py`) | base de dados de estilos, paletas, letras, gráficos e regras de UX; procura com `python3 ~/.claude/skills/ui-ux-pro-max/scripts/search.py "<termos>" --domain <style\|color\|typography\|ux\|chart…>` (local, sem rede) |
| `impeccable/` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) (`.claude/skills/impeccable`, commit `9368675`) | auditar, criticar, polir, simplificar ou tornar mais ousado um ecrã; lê o `DESIGN.md`. O script `scripts/impeccable` descarrega na primeira vez o motor do GitHub (verificado por SHA-256) |
| `humanizer/` | [blader/humanizer](https://github.com/blader/humanizer) (commit `8c307f3`) | tirar o "tom de IA" de textos (site, guias, emails); para Instagram há o `ig-humanizer` |
| `ponytail/`, `ponytail-audit/`, `-review/`, `-debt/`, `-gain/`, `-help/` | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) (commit `09c434a`) | código: a alteração mais pequena que resolve; `ponytail-audit` (auditoria do repositório) e `ponytail-review` (revisão de uma alteração) |
| `instagram-marketing/` e `ig-*/` | [sergebulaev/instagram-skills](https://github.com/sergebulaev/instagram-skills) (commit `6a12448`); os caminhos `../../references/` passaram a `../instagram-marketing/references/`, e `references/voice-profile.md` está preenchido com a voz do Mealheiro | Instagram: legendas (`ig-caption-writer`), carrosséis (`ig-carousel-planner`), plano da semana (`ig-content-planner`), hashtags, ganchos de Reels, tirar o "tom de IA" (`ig-humanizer`), perfil (`ig-profile-optimizer`) e adaptar textos de outras redes |
| `gsap-core/`, `gsap-timeline/`, `gsap-scrolltrigger/`, `gsap-plugins/`, `gsap-utils/`, `gsap-performance/`, `gsap-frameworks/`, `gsap-react/` | [greensock/gsap-skills](https://github.com/greensock/gsap-skills) (commit `aed9cfd`) | as skills oficiais do GSAP: animações em JavaScript (tweens, curvas, stagger, timelines, scroll). Pedido de 28/10: "use a skill do gsap: ease-out, 250 ms, stagger 40 ms" são os valores por omissão |
| `threejs-*/` (13) | [CloudAI-X/threejs-skills](https://github.com/CloudAI-X/threejs-skills) (commit `0e18186`) | 3D no browser com three.js (cena, luzes, materiais, shaders, desempenho) |
| `motion-design/` | [LottieFiles/motion-design-skill](https://github.com/LottieFiles/motion-design-skill) (`skills/motion-design`, commit `f9a8a04`) | princípios de movimento (tempos, curvas, coreografia, princípios da Disney adaptados à interface) |
| `video-shotcraft/` | [Vincentwei1021/video-shotcraft](https://github.com/Vincentwei1021/video-shotcraft) (commit `5a2e98d`, Apache-2.0; sem as traduções do README, a galeria, `shot-polish/`, `publish/`, `jianying-export/` nem `videos/`) | vídeos de produto em código com o [Remotion](https://www.remotion.dev/): 124 cartões de planos (`references/shots/`, com o código em `demos/`), um modelo completo (`template/`), componentes (`assets/lib/`) e o editor `workbench/`. A música e os efeitos sonoros (`assets/audio/bgm`, `sfx`, ~37 MB) e as imagens do modelo (`template/public`) não estão no repositório: `sh .claude/skills/video-shotcraft/buscar-extras.sh` descarrega-os (ficam fora do git). Neste ambiente o Remotion grava com o browser já instalado: `--browser-executable=/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell` |
| `diagram-design/` | [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) (commit `0cf73c3`, MIT; só a pasta `skills/diagram-design`) | diagramas (fluxos, processos, linhas do tempo, comparações e mais 40 tipos) numa página HTML+SVG, exportáveis para PNG. Já com as cores do Mealheiro em `references/style-guide.md` (creme, verde, laranja escuro `#AE4B0A` para passar 4,5:1 no creme) e letra do sistema. Para guias do site, carrosséis e documentação. Verificar com `python3 .claude/skills/diagram-design/scripts/self_check.py --offline <ficheiro>` |
| `video-to-skill/` | [brenoepics/video-to-skill](https://github.com/brenoepics/video-to-skill) (commit `1643708`, MIT; só o `SKILL.md` e `references/`, sem o código Rust) | transformar um vídeo (ficheiro ou link do YouTube) numa skill: ouve a narração, lê o ecrã, escreve os passos com o minuto de cada um e testa-os. Na primeira vez descarrega o extrator `vts-extract` 0.3.0, o ffmpeg, o yt-dlp e os modelos de voz (mostra a lista antes e confere o SHA-256 de cada um). Nas sessões na nuvem, instalar a skill gerada com `--scope project` (a pasta `~/.claude/skills` perde-se) |
| `graph/`, `map-route/`, `breakdown/`, `minimalistic-graphics/`, `stick-figure/`, `zach-d-films/` (usam o kit partilhado `~/.claude/kit`) | [artemnovitckii/claude-animation-skills](https://github.com/artemnovitckii/claude-animation-skills) (commit `5dbea55`, MIT); o kit partilhado está em `animation-kit/` (instalado em `~/.claude/kit`) | animações para reels sem filmagens: gráfico de linha com um número a subir (`/graph`), rota num mapa 3D (`/map-route`), vista explodida de um telemóvel (`/breakdown`), arte de linhas a preto e branco (`/minimalistic-graphics`) e explicadores com bonecos (`/stick-figure`) ou em 3D cartoon (`/zach-d-films`). Preparar o kit uma vez por sessão: `cd ~/.claude/kit && npm install && mkdir -p vendor && curl -fsSL https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js -o vendor/gsap.min.js` (o `setup.sh` também instala o Chromium do Playwright, que aqui já existe: não o correr na nuvem). A voz (`--voice`, ~1 GB) é a Kokoro, só em inglês e português do Brasil. No `/graph` acrescentámos `"locale": "pt-PT"` (743,76 €) e `"colors"` (as cores da marca). Nunca inventar números: só os da família de exemplo |
| `hyperframes/` | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) (`skills/hyperframes`, commit `604a25f`, Apache-2.0; só esta skill — o plugin HyperFrames em `.claude/settings.json` traz as outras: `hyperframes-cli`, `media-use`, `slideshow`…) | vídeos feitos em HTML e gravados frame a frame (filmes de lançamento, explicadores, gráficos, mapas, verticais, legendas): o contrato de gravação, o ciclo de trabalho e o que cada tipo de vídeo precisa. A ferramenta é `npx hyperframes <comando>` (0.9.12 testada aqui; o `usage` diz "unknown" sem conta HeyGen) |
| `find-skills/` | [vercel-labs/skills](https://github.com/vercel-labs/skills) (`skills/find-skills`, commit `9197d91`, MIT) | procurar skills no ecossistema aberto (`npx skills find <termo>`) quando se pergunta "há uma skill para…?". Instalar só com o pedido de quem usa, no repositório (`.claude/skills/`) e com a linha nesta tabela |
| `agent-browser/` | [vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser) (`skills/agent-browser`, commit `6682da3`, Apache-2.0) | controlar um browser pela linha de comandos (abrir páginas, clicar, preencher, capturas, testes exploratórios). O `SKILL.md` só aponta para o guia, que vem da ferramenta: `agent-browser skills get core`. Em cada sessão nova: `npm i -g agent-browser@0.41.2` e, na nuvem, usar o Chromium que já existe (não correr `agent-browser install`): `export AGENT_BROWSER_EXECUTABLE_PATH=/opt/pw-browsers/chromium-1243/chrome-linux64/chrome`. Os testes da app continuam no Playwright (`npm run test:e2e`) |
| `grilling/` | [mattpocock/skills](https://github.com/mattpocock/skills) (`skills/productivity/grilling`, commit `4ae2317`, MIT; só esta) | pôr um plano ou uma ideia à prova: perguntas em rondas (numeradas, com a resposta recomendada) até tudo estar decidido. Para pensar uma funcionalidade nova antes de a fazer |
| `design-dna/` | [zanwei/design-dna](https://github.com/zanwei/design-dna) (commit `593e39b`, sem as imagens de exemplo nem os README traduzidos) | tirar o "ADN" de um design a partir de capturas (cores, letras, estilo, efeitos) num JSON, e gerar a partir dele; os scripts de cores (`scripts/`, opcionais) precisam de `npm install` (sharp) |

## Já disponível em todas as sessões (não precisa do kit)

- **Ligações da conta claude.ai** (Definições → Conectores): Google Drive, Canva, Claude Docs, GitHub, Repo Studio
  (vídeos e imagens com IA; o plano gratuito só faz vídeos até 10 s). O ambiente "Default" já deixa descarregar de
  `repostudio.com.br`.
- **Skills de SEO** ([AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo), v2.4.2) e **graphify** (grafo de
  conhecimento de um repositório): instaladas pelo mesmo script de configuração do ambiente.
- Plugins da Anthropic (vendas, marketing, design, produtividade) e as skills da Anthropic (docx, pdf, pptx, xlsx…).

## Outros repositórios que vimos

- [we-promise/sure](https://github.com/we-promise/sure) (o antigo Maybe Finance, AGPL): ideias para apps de finanças
  (regras automáticas, recorrentes detetados…). Só as ideias, nunca o código (a licença AGPL obrigaria a abrir o nosso).
- [swamimalode07/rare-ui](https://github.com/swamimalode07/rare-ui): componentes shadcn/React (ex.: `fluid-orb`, uma bola
  animada em WebGL). Instalam-se com `npx shadcn@latest add swamimalode07/rare-ui/<nome>` em projetos React com Tailwind;
  em HTML simples, reescreve-se o componente.
- `awesome-design-md`: exemplos de `DESIGN.md` (cores, letras, componentes)
  para começar o de um projeto novo.
- Vistos e deixados de fora (plataformas inteiras ou bibliotecas, não skills): `gstack`, `claude-mem`,
  `everything-claude-code`, `ruflo`, `OmniRoute`, `mem0`, `Scrapegraph-ai`, `screenshot-to-code`, `banana-claude`
  (precisa de chave da Gemini), `obsidian-skills`, `book-to-skill`.

## Bibliotecas e programas de vídeo, animação e 3D

Não são skills: são bibliotecas e programas. Não vão para os repositórios (são grandes e têm as suas licenças). Instalam-se quando
são precisos, fora do repositório (na sessão, na pasta temporária; ou no Mac).

| O quê | Onde corre | Como |
|---|---|---|
| [Remotion](https://github.com/remotion-dev/remotion) | aqui (Node) | `npm i remotion @remotion/cli` numa pasta de trabalho; as skills `remotion-*` explicam o resto |
| [anime.js](https://github.com/juliangarnier/anime), [Motion](https://github.com/motiondivision/motion), [lottie-web](https://github.com/airbnb/lottie-web) | aqui e no browser | `npm i animejs motion lottie-web` (animações em JavaScript; o Lottie toca animações exportadas do After Effects) |
| [three.js](https://github.com/mrdoob/three.js), [three-gpu-pathtracer](https://github.com/gkjohnson/three-gpu-pathtracer), [postprocessing](https://github.com/pmndrs/postprocessing), [three.quarks](https://github.com/Alchemist0823/three.quarks), [Tweakpane](https://github.com/cocopon/tweakpane) | aqui e no browser | `npm i three three-gpu-pathtracer postprocessing three.quarks tweakpane` (3D, luz realista, efeitos de pós-produção, partículas e um painel para afinar valores); as skills `threejs-*` ajudam |
| [JoltPhysics](https://github.com/jrouwe/JoltPhysics) | aqui e no browser | é C++; no browser usa-se a versão WebAssembly: `npm i jolt-physics` (física: moedas a cair, o porquinho a abanar) |
| [Manim](https://github.com/ManimCommunity/manim) | aqui (Python) | precisa de `apt-get install libpango1.0-dev`; num ambiente virtual: `python3 -m venv venv && venv/bin/pip install manim` (no Python do sistema falha). Sem LaTeX: o texto vai com `Text`, não com `MathTex` nem `DecimalNumber` |
| [librosa](https://github.com/librosa/librosa) | aqui (Python) | já está instalado; mede o ritmo da música (`scenario-kinetic-film/scripts/beat_grid.py`) |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | aqui | já está instalado (`ffmpeg`): cortar, juntar, comprimir e tirar imagens dos vídeos |
| [WhisperX](https://github.com/m-bain/whisperX) | no Mac (ou aqui, com rede) | transcreve a voz com o tempo de cada palavra, para legendas. Aqui precisa de `huggingface.co`, `*.hf.co` (os ficheiros dos modelos vêm de `us.aws.cdn.hf.co` e `cas-server.xethub.hf.co`) e `download.pytorch.org` autorizados na rede do ambiente; instala-se num ambiente virtual com `pip install whisperx` (sem placa gráfica: `compute_type="int8"`; em português o modelo `medium` acerta onde o `small` falha). O alinhamento das palavras precisa uma vez de `import nltk, nltk.pathsec as p; p.ALLOW_PROXIED_FETCH = True; nltk.download('punkt_tab')`. Testado a 2/11/2026: texto certo e o tempo de cada palavra |
| [CosyVoice](https://github.com/QwenAudio/CosyVoice) | computador com placa gráfica NVIDIA | voz sintética a partir de texto; precisa de modelos do Hugging Face e de GPU. No Mac de 24 GB fica muito lento |
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) | Mac ou computador com GPU | imagens e vídeo com IA por nós (como o Imagination Studio, mais leve); no Mac M4 de 24 GB dá para imagens com modelos pequenos. Instalar a app ComfyUI Desktop |
| [Blender MCP](https://github.com/ahujasid/mcp-for-blender) | Mac, com o Blender e o Claude Desktop | o Claude controla o Blender (modelar o porquinho em 3D, cenas). Instala-se o add-on no Blender e o servidor MCP no Claude Desktop (`uvx blender-mcp`) |
| [OBS Studio](https://github.com/obsproject/obs-studio) | Mac | gravar o ecrã (a app em uso) para vídeos e tutoriais |
| [LosslessCut](https://github.com/mifi/lossless-cut) | Mac | cortar vídeos sem perder qualidade (o FFmpeg com botões) |

