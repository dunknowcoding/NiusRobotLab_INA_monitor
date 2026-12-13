// Exercise the same file URL resolution as Electron's production BrowserWindow.
import assert from "node:assert/strict";
import { readFileSync, statSync } from "node:fs";
import { URL } from "node:url";

const index = new URL("./dist-renderer/index.html", import.meta.url);
const html = readFileSync(index, "utf8");
const assets = [...html.matchAll(/<(?:script|link)\b[^>]*?\b(?:src|href)="([^"]+)"/gi)]
  .map(([, path]) => new URL(path, index));
assert(assets.some(url => url.pathname.endsWith(".js")), "Missing renderer script");
assert(assets.some(url => url.pathname.endsWith(".css")), "Missing renderer styles");
for (const url of assets) {
  assert(url.href.startsWith(new URL("./", index).href), "Asset outside renderer: " + url);
  assert(statSync(url).isFile(), "Missing asset: " + url);
}
