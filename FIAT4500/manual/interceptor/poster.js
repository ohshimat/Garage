(() => {
  "use strict";
  const base = new URL("./", document.currentScript.src);
  const status = document.getElementById("interceptor-status");
  const image = document.getElementById("interceptor-poster");
  const download = document.getElementById("interceptor-download");
  const load = async (file, method) => {
    const response = await fetch(new URL(file, base));
    if (!response.ok) throw new Error("HTTP " + response.status + ": " + file);
    return response[method]();
  };
  const digest = async (bytes) => Array.from(new Uint8Array(await crypto.subtle.digest("SHA-256", bytes)), b => b.toString(16).padStart(2, "0")).join("");
  (async () => {
    if (!window.crypto || !crypto.subtle) throw new Error("SHA-256 requires a secure browser context.");
    const m = await load("manifest.json", "json");
    const chunks = await Promise.all(m.parts.map(async p => {
      const bytes = await load(p.file, "arrayBuffer");
      if (bytes.byteLength !== p.size || await digest(bytes) !== p.sha256) throw new Error("Part mismatch: " + p.file);
      return new Uint8Array(bytes);
    }));
    const joined = new Uint8Array(chunks.reduce((n, c) => n + c.length, 0));
    let offset = 0;
    for (const chunk of chunks) { joined.set(chunk, offset); offset += chunk.length; }
    if (joined.length !== m.size || await digest(joined) !== m.sha256) throw new Error("Original SHA-256 mismatch");
    const url = URL.createObjectURL(new Blob([joined], {type: m.media_type}));
    image.src = url; image.hidden = false;
    download.href = url; download.download = m.filename; download.hidden = false;
    status.textContent = "原本復元・SHA-256照合成功（1024 × 1536 px）";
  })().catch(err => { status.textContent = "復元に失敗しました：" + err.message + "。リポジトリの restore.py でも復元できます。"; });
})();
