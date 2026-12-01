# ⚡ OpenClaudia Web Interface

A zero-install, browser-native marketing workspace. Every build is one self-contained HTML file — no Node, no bundler, no backend.

**[→ Open the portal](index.html)** · **[→ Launch Power Core v4](openclaudia-power-core-v4.html)** · **[→ Free local Ollama](openclaudia-ollama.html)**

## Quick start

1. Open the portal, or any single `.html` file directly.
2. Paste an API key (or pick Ollama for 100% local).
3. Choose a skill, describe your product, hit **Run Skill**.

Keys live in `localStorage` only. Requests go from your tab to the provider.

## Deploying

1. **Settings → Pages → Source: GitHub Actions.** Not "Deploy from a branch" — the workflow fails at the deploy job otherwise.
2. Push to `main`. `.github/workflows/deploy-pages.yml` stages `*.html` and publishes.
3. Live at `https://zettabyte8.github.io/Cool-power-core-Claudia-web-interface-/`

## Providers

| Edition | Endpoint | Native toggles |
| :-- | :-- | :-- |
| Power Core v4 | all of the below | provider switch, temperature |
| Gemini | `generativelanguage.googleapis.com` | search grounding |
| Venice.ai | `api.venice.ai` | web search, system prompt |
| Claude | `api.anthropic.com` | extended thinking |
| Grok | `api.x.ai` | live search |
| OpenRouter | `openrouter.ai` | 100+ models |
| Ollama | `localhost:11434` | fully offline |

## Layout controls (v4)

Drag the divider left of the output pane to widen the skill list. Drag the strip above the input box to grow the composer, or use its bottom-right corner. `A−`/`A+` scales text, `⤢` resets, `?` lists shortcuts. All sizes persist across reloads.

## Repository structure

| File | Role |
| :-- | :-- |
| `index.html` | Portal + connection tester |
| `openclaudia-power-core-v4.html` | **Flagship.** 20 skills, 10 providers |
| `openclaudia-power-core-v3.html` | Previous flagship, superseded |
| `openclaudia-power-core-v2.html`, `openclaudia-power-core.html` | Earlier cores |
| `openclaudia-studio.html`, `openclaudia.html` | Studio and Lite |
| `openclaudia-<provider>.html` | Dedicated editions |
| `openclaudia-*-v1.html`, `*-v1b.html` | Renamed from `(1)`/`(2)` duplicates |
| `index-legacy-*.html` | Renamed from `index (1)`/`(2)` |
| `i18n-INDEX.md` | Language pack index |
| `.github/workflows/deploy-pages.yml` | Pages deploy |

## Security

Zero backend. Keys, skills, brand profile and history stay in `localStorage`. Any page you host can read keys stored on that origin — don't reuse them across untrusted hosts.

## License

MIT.