---

## Deriving the other 10 provider builds

`openclaudia-venice.html` is the template. Per file, change exactly five things — nothing else differs:

| File | Endpoint | Auth header | Default model | Toggle label |
|---|---|---|---|---|
| `-gemini.html` | `generativelanguage.googleapis.com/v1beta/models/{m}:streamGenerateContent?alt=sse&key=` | query param | `gemini-2.5-flash` | `google_search` |
| `-claude.html` | `api.anthropic.com/v1/messages` | `x-api-key` + `anthropic-dangerous-direct-browser-access` | `claude-sonnet-4-20250514` | thinking budget |
| `-grok.html` | `api.x.ai/v1/chat/completions` | Bearer | `grok-3-latest` | `search_parameters` |
| `-openrouter.html` | `openrouter.ai/api/v1/chat/completions` | Bearer | `openrouter/free` | `:online` suffix |
| `-mistral.html` | `api.mistral.ai/v1/chat/completions` | Bearer | `mistral-large-latest` | `safe_prompt` |
| `-deepseek.html` | `api.deepseek.com/chat/completions` | Bearer | `deepseek-chat` | reasoning trace |
| `-groq.html` | `api.groq.com/openai/v1/chat/completions` | Bearer | `llama-3.3-70b-versatile` | latency timer |
| `-perplexity.html` | `api.perplexity.ai/chat/completions` | Bearer | `sonar` | recency filter |
| `-cohere.html` | `api.cohere.com/v2/chat` | Bearer | `command-a-03-2025` | v2 body shape |
| `-together.html` | `api.together.xyz/v1/chat/completions` | Bearer | `meta-llama/Llama-3.3-70B-Instruct-Turbo` | — |

Gemini and Claude need their own request bodies (they are in v4's `callAI`, copy those branches verbatim). Cohere's v2 shape differs from OpenAI — use `{ model, messages:[{role:"user",content:[{type:"text",text}]}], stream:true }`. Change the accent colour per edition so they're distinguishable at a glance.

**What's done:** flagship with all 10 providers and full layout control, portal with a working tester and correct counts, two provider editions, the deploy workflow in its correct location, the missing badge target, corrected README, rename map, manifest.

**What's left:** the 10 derived provider editions above, and a decision on the 13 `QUICK-START-i18n-batch*.zip` archives — they're ~13 unreferenced binaries. Either index them properly in `i18n-INDEX.md` or unpack them into `i18n/` and drop the zips, which is what `i18n-INDEX.md` currently assumes you'll do.

Two live-verify items remain from last batch: `grok-3-latest` against your key, and whether your Pages environment has protection rules that block the deploy job. Both fail fast and loudly.