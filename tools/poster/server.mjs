import { createReadStream } from "node:fs";
import { createServer } from "node:http";
import { extname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const root = fileURLToPath(new URL(".", import.meta.url));
const port = Number(process.env.LUMEN_POSTER_PORT || 58035);
const types = { ".html": "text/html; charset=utf-8", ".css": "text/css; charset=utf-8", ".js": "text/javascript; charset=utf-8" };

createServer((request, response) => {
  const pathname = new URL(request.url, `http://${request.headers.host}`).pathname;
  const relative = pathname === "/" ? "index.html" : pathname.slice(1);
  const file = resolve(root, relative);
  if (!file.startsWith(root)) {
    response.writeHead(403).end();
    return;
  }
  const stream = createReadStream(file);
  stream.on("open", () => response.writeHead(200, { "Content-Type": types[extname(file)] || "application/octet-stream" }));
  stream.on("error", () => response.writeHead(404).end());
  stream.pipe(response);
}).listen(port, "127.0.0.1", () => process.stdout.write(`ready:${port}\n`));
