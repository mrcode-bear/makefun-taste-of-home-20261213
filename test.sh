#!/bin/sh
# Local test for the taste of home line: run main.ts, then check
# /output/entry.txt against the 200-character gate.
set -eu
node main.ts
python3 -c "
import pathlib
t = pathlib.Path('/output/entry.txt').read_text(encoding='utf-8')
print('chars:', len(t))
print('content:', t)
assert 1 <= len(t) <= 200, 'length out of gate range'
assert '\n' not in t, 'not one line'
print('GATE PASS')
"
