const h = { "Content-Type": "application/json" };
/* auth by mode */
if (PROVIDER.auth === "bearer") h.Authorization = `Bearer ${key}`;
if (PROVIDER.auth === "anthropic") { h["x-api-key"] = key; h["anthropic-version"] = "2023-06-01"; h["anthropic-dangerous-direct-browser-access"] = "true"; }

const url = PROVIDER.auth === "query"
  ? PROVIDER.endpoint.replace("{model}", encodeURIComponent(model)).replace("{key}", encodeURIComponent(key))
  : PROVIDER.endpoint;

const res = await fetch(url, { method:"POST", signal: controller.signal, headers: h,
  body: JSON.stringify(PROVIDER.buildBody(PROVIDER, model, sys, user, temp)) });