"""Reconstruct the exact original poster from the local checked-out parts.
Python 3, standard library only. Run in any directory; no network needed.
"""
import hashlib
import json
from pathlib import Path

root = Path(__file__).resolve().parent
m = json.loads((root / "manifest.json").read_text(encoding="utf-8"))
chunks = []
for p in m["parts"]:
    data = (root / p["file"]).read_bytes()
    if len(data) != p["size"] or hashlib.sha256(data).hexdigest() != p["sha256"]:
        raise SystemExit(f"Part mismatch: {p['file']}")
    chunks.append(data)
data = b"".join(chunks)
if len(data) != m["size"] or hashlib.sha256(data).hexdigest() != m["sha256"]:
    raise SystemExit("Original checksum mismatch")
target = root / m["filename"]
if target.exists():
    if target.read_bytes() == data:
        print(f"Already verified: {target}")
        raise SystemExit(0)
    raise SystemExit(f"Refusing to overwrite: {target}")
with target.open("xb") as f:
    f.write(data)
print(f"PASS: {target} ({len(data)} bytes; exact SHA-256 match)")
