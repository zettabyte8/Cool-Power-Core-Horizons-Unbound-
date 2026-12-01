const PROVIDER = /*@PROVIDER@*/{
  id: "venice",
  label: "Venice.ai",
  endpoint: "https://api.venice.ai/api/v1/chat/completions",
  models: ["llama-3.3-70b"],
  auth: "bearer",
  toggle: "web",
  note: "",
  buildBody: (p, model, sys, user, temp) => ({
    model, stream: true, temperature: temp,
    messages: [{ role:"system", content: sys }, { role:"user", content: user }],
    venice_parameters: { enable_web_search: flags.web ? "auto" : "off" }
  }),
  parseDelta: (json) => json.choices?.[0]?.delta?.content || ""
};