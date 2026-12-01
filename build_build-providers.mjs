#!/usr/bin/env node
// Usage: node build/build-providers.mjs [--only gemini,grok]
// Requires the template to contain the /*@PROVIDER@*/ marker and the
// body/parse hook dispatch described in PATCH-PROVIDER-BUILDS.md §"Hooks".
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { createHash } from "node:crypto";
import { resolve, dirname } from "node:path";

const root = resolve(dirname(new URL(import.meta.url).pathname), "..");
const spec = JSON.parse(readFileSync(resolve(root, "build/providers.spec.json"), "utf8"));
const only = process.argv.includes("--only")
  ? process.argv[process.argv.indexOf("--only") + 1].split(",")
  : null;

const template = readFileSync(resolve(root, spec.template), "utf8");
const tplSha = createHash("sha256").update(template).digest("hex").slice(0, 8);

function must(hay, needle, label) {
  if (!hay.includes(needle)) {
    console.error(`ANCHOR MISSING: ${label}\n  expected: ${needle.slice(0, 80)}`);
    process.exit(1);
  }
}

must(template, "/*@PROVIDER@*/", "provider config marker");
must(template, "--accent:#10b981", "accent variable");
must(template, "<title>", "title tag");

const BODIES = {
  openai: (p, model, sys, user, temp) => ({
    model, stream: true, temperature: temp,
    messages: [{ role: "system", content: sys }, { role: "user", content: user }]
  }),
  gemini: (p, model, sys, user, temp) => ({
    system_instruction: { parts: [{ text: sys }] },
    contents: [{ parts: [{ text: user }] }],
    generationConfig: { temperature: temp },
    ...(p.toggle === "search" ? { tools: [{ google_search: {} }] } : {})
  }),
  anthropic: (p, model, sys, user, temp) => ({
    model, max_tokens: 4096, stream: true, temperature: temp,
    system: sys, messages: [{ role: "user", content: user }],
    ...(p.toggle === "thinking" ? { thinking: { type: "enabled", budget_tokens: 4000 } } : {})
  }),
  cohere: (p, model, sys, user, temp) => ({
    model, stream: true, temperature: temp,
    messages: [
      { role: "system", content: [{ type: "text", text: sys }] },
      { role: "user", content: [{ type: "text", text: user }] }
    ]
  })
};

const PARSERS = {
  openai: "json.choices?.[0]?.delta?.content || \"\"",
  gemini: "(json.candidates?.[0]?.content?.parts || []).map(p => p.text || \"\").join(\"\")",
  anthropic: "json.type === \"content_block_delta\" ? (json.delta?.text || \"\") : \"\"",
  reasoning: "json.choices?.[0]?.delta?.content || json.choices?.[0]?.delta?.reasoning_content || \"\""
};

const AUTH = {
  bearer: "h.Authorization = `Bearer ${key}`;",
  query: "",
  anthropic: "h[\"x-api-key\"] = key; h[\"anthropic-version\"] = \"2023-06-01\"; h[\"anthropic-dangerous-direct-browser-access\"] = \"true\";"
};

const stamp = new Date().toISOString();
let built = 0;

for (const p of spec.providers) {
  if (only && !only.includes(p.id)) continue;

  const cfg = `/*@PROVIDER@*/{
    id: ${JSON.stringify(p.id)},
    label: ${JSON.stringify(p.label)},
    endpoint: ${JSON.stringify(p.endpoint)},
    models: ${JSON.stringify(p.models)},
    auth: ${JSON.stringify(p.auth)},
    toggle: ${JSON.stringify(p.toggle)},
    note: ${JSON.stringify(p.note || "")},
    buildBody: ${BODIES[p.body].toString()},
    parseDelta: (json) => ${PARSERS[p.parse]}
  }`;

  let out = template
    .replace(/\/\*@PROVIDER@\*\/\{[\s\S]*?\n  \}/, cfg)
    .replace(/--accent:\s*#[0-9a-fA-F]{6}/, `--accent:${p.accent}`)
    .replace(/<title>[^<]*<\/title>/, `<title>OpenClaudia — ${p.label} Edition</title>`)
    .replace("</head>",
      `<meta name="oc-version" content="4.0.1">\n<meta name="oc-built" content="${stamp}">\n<meta name="oc-template-sha" content="${tplSha}">\n</head>`);

  // per-edition storage namespace so builds don't share localStorage
  out = out.split("oc_venice_").join(`oc_${p.id}_`).split("oc-venice-").join(`oc-${p.id}-`);

  const file = resolve(root, spec.output.replace("{id}", p.id));
  writeFileSync(file, out, "utf8");
  console.log(`built ${file.replace(root + "/", "")}  (${out.length} bytes)`);
  built++;
}

console.log(`\n${built} edition(s) from template sha ${tplSha}`);
if (!built) { console.error("nothing built"); process.exit(1); }