import { spawn, spawnSync } from "node:child_process";
import { mkdirSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const toolDir = dirname(fileURLToPath(import.meta.url));
const root = resolve(toolDir, "../..");
const outputDir = resolve(root, "assets/preview");
const npxCli = process.platform === "win32"
  ? resolve(dirname(process.execPath), "node_modules/npm/bin/npx-cli.js")
  : "npx";
const cli = process.platform === "win32"
  ? [npxCli, "--yes", "--package", "@playwright/cli", "playwright-cli"]
  : ["--yes", "--package", "@playwright/cli", "playwright-cli"];
const port = 58035;

mkdirSync(outputDir, { recursive: true });

function run(session, ...args) {
  const result = spawnSync(process.platform === "win32" ? process.execPath : "npx", [...cli, `-s=${session}`, ...args], {
    cwd: root,
    encoding: "utf8",
    stdio: ["ignore", "pipe", "pipe"]
  });
  if (result.status !== 0) {
    throw new Error([result.error, result.stdout, result.stderr].filter(Boolean).join("\n"));
  }
  return result.stdout;
}

const server = spawn(process.execPath, [resolve(toolDir, "server.mjs")], {
  cwd: root,
  stdio: ["ignore", "pipe", "inherit"]
});

await new Promise((resolveReady, reject) => {
  const timer = setTimeout(() => reject(new Error("Poster server did not start")), 10000);
  server.stdout.on("data", (chunk) => {
    if (chunk.toString().includes(`ready:${port}`)) {
      clearTimeout(timer);
      resolveReady();
    }
  });
  server.on("error", reject);
  server.on("exit", (code) => code && reject(new Error(`Poster server exited with ${code}`)));
});

try {
  for (const { lang, file } of [
    { lang: "en", file: "lumen-series-poster-en.png" },
    { lang: "zh-CN", file: "lumen-series-poster-zh-cn.png" }
  ]) {
    const session = `lumen-poster-${lang.toLowerCase().replace(/[^a-z]+/g, "-")}`;
    const url = `http://127.0.0.1:${port}/index.html?lang=${encodeURIComponent(lang)}`;
    const output = resolve(outputDir, file);

    try {
      run(session, "open", url);
      run(session, "resize", "3840", "1920");
      run(
        session,
        "eval",
        "() => { const d = window.posterDiagnostics(); const invalid = d.poster.width !== 3840 || d.poster.height !== 1920 || d.sheets.some((s) => !s.insidePoster || !s.labelInsideSheet || !s.headingInsideSheet || !s.scrollFits); if (invalid) throw new Error(JSON.stringify(d)); return d; }"
      );
      run(session, "screenshot", `--filename=${output}`);
      process.stdout.write(`Rendered ${file}\n`);
    } finally {
      spawnSync(process.platform === "win32" ? process.execPath : "npx", [...cli, `-s=${session}`, "close"], { cwd: root, stdio: "ignore" });
    }
  }
} finally {
  server.kill();
}
