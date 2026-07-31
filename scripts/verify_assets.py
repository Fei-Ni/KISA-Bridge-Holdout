#!/usr/bin/env python3
import hashlib
from pathlib import Path


repo_root = Path(__file__).resolve().parents[1]
manifest = repo_root / "SHA256SUMS"

failures = []
for line in manifest.read_text(encoding="utf-8").splitlines():
    expected, relative_path = line.split(maxsplit=1)
    path = repo_root / relative_path
    if not path.is_file():
        failures.append(f"missing: {relative_path}")
        continue

    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(8 * 1024 * 1024), b""):
            digest.update(chunk)
    actual = digest.hexdigest()
    if actual != expected:
        failures.append(f"hash mismatch: {relative_path}: {actual}")
    else:
        print(f"OK  {relative_path}")

if failures:
    raise SystemExit("\n".join(failures))

print("All artifact hashes match.")
