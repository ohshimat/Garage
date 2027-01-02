#!/usr/bin/env python3
"""Garage split binary archive v1. Python 3.8+; standard library only."""
import argparse
import datetime
import hashlib
import json
import mimetypes
from pathlib import Path
import re

FORMAT = 'Garage split binary archive v1'
LIMIT = 64 * 1024 * 1024  # local helper memory bound, not a GitHub limit


def hashes(data):
    return {
        'size': len(data),
        'sha256': hashlib.sha256(data).hexdigest(),
        'git_blob_sha1': hashlib.sha1(f'blob {len(data)}\0'.encode('ascii') + data).hexdigest(),
    }


def safe_name(name):
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9._-]*', name) or name.endswith('.'):
        raise ValueError('Use a simple ASCII basename, e.g. Poster_20270102.png')
    if name.split('.')[0].upper() in {'CON', 'PRN', 'AUX', 'NUL'} | {f'{p}{n}' for p in ('COM', 'LPT') for n in range(1, 10)}:
        raise ValueError('Reserved filename')
    if name.lower() in {'manifest.json', 'parts', 'restore.py', 'poster.js', 'readme.md', 'binary_archive.py'}:
        raise ValueError('Archive metadata filename is reserved')
    return name


def split(source, root, filename, chunk_bytes):
    filename = safe_name(filename or source.name)
    if not 0 < chunk_bytes <= 300000 or chunk_bytes % 3:
        raise ValueError('chunk bytes must be a multiple of 3, at most 300000')
    if not source.is_file() or not 0 < source.stat().st_size <= LIMIT:
        raise ValueError('Source must be a nonempty file of at most 64 MiB')
    data = source.read_bytes()
    if not 0 < len(data) <= LIMIT:
        raise ValueError('Source size changed or exceeds limit')
    root.mkdir(parents=False, exist_ok=False)
    (root / 'parts').mkdir()
    m = dict(format=FORMAT, created=datetime.date.today().isoformat(), filename=filename,
             media_type=mimetypes.guess_type(filename)[0] or 'application/octet-stream',
             **hashes(data), parts=[])
    for i, start in enumerate(range(0, len(data), chunk_bytes), 1):
        chunk = data[start:start + chunk_bytes]
        part = f'parts/part-{i:02d}.bin'
        with (root / part).open('xb') as f:
            f.write(chunk)
        m['parts'].append(dict(file=part, **hashes(chunk)))
    with (root / 'manifest.json').open('x', encoding='utf-8', newline='\n') as f:
        json.dump(m, f, indent=2, ensure_ascii=False)
        f.write('\n')
    verify(root)
    print(f"Split: {len(m['parts'])} parts; {m['size']} bytes; SHA-256 {m['sha256']}")


def verify(root):
    m = json.loads((root / 'manifest.json').read_text(encoding='utf-8'))
    if m['format'] != FORMAT or not 0 < m['size'] <= LIMIT or not m['parts']:
        raise ValueError('Unsupported archive format or size')
    safe_name(m['filename'])
    chunks, total = [], 0
    if (root / 'parts').is_symlink():
        raise ValueError('Symlinked parts directory refused')
    for i, p in enumerate(m['parts'], 1):
        name = f'parts/part-{i:02d}.bin'
        if p['file'] != name or not 0 < p['size'] <= 300000:
            raise ValueError('Invalid part order or size')
        f = root / name
        if f.is_symlink() or not f.is_file() or f.stat().st_size != p['size']:
            raise ValueError(f'Invalid part: {name}')
        data = f.read_bytes()
        if any(p[k] != v for k, v in hashes(data).items()):
            raise ValueError(f'Part mismatch: {name}')
        total += len(data)
        if total > m['size']:
            raise ValueError('Parts exceed expected size')
        chunks.append(data)
    data = b''.join(chunks)
    if any(m[k] != v for k, v in hashes(data).items()):
        raise ValueError('Original checksum mismatch')
    print(f"PASS: {len(chunks)} parts, {len(data)} bytes, SHA-256 {m['sha256']}")
    return m, data


def restore(root):
    m, data = verify(root)
    target = root / m['filename']
    if target.is_symlink():
        raise ValueError('Symlinked output refused')
    if target.exists():
        if target.is_file() and target.stat().st_size == len(data) and target.read_bytes() == data:
            print(f'Already verified: {target}')
            return
        raise FileExistsError(f'Refusing to overwrite: {target}')
    with target.open('xb') as f:
        f.write(data)
    if hashes(target.read_bytes()) != hashes(data):
        raise IOError('Written output failed readback; preserve original and inspect output')
    print(f'Restored: {target}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)
    p = sub.add_parser('split')
    p.add_argument('source', type=Path)
    p.add_argument('archive', type=Path)
    p.add_argument('--filename')
    p.add_argument('--chunk-bytes', type=int, default=300000)
    for command in ('verify', 'restore'):
        p = sub.add_parser(command)
        p.add_argument('archive', type=Path)
    a = parser.parse_args()
    if a.command == 'split':
        split(a.source, a.archive, a.filename, a.chunk_bytes)
    elif a.command == 'verify':
        verify(a.archive)
    else:
        restore(a.archive)


if __name__ == '__main__':
    main()
