#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把 src/generic_tpl.html 与 src/gen_dict.json 合并成单文件 index.html"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
tpl = (ROOT / 'src' / 'generic_tpl.html').read_text(encoding='utf-8')
dct = (ROOT / 'src' / 'gen_dict.json').read_text(encoding='utf-8')

if '__DICT_PLACEHOLDER__' not in tpl:
    raise SystemExit('模板里找不到 __DICT_PLACEHOLDER__ 占位符')

out = ROOT / 'index.html'
out.write_text(tpl.replace('__DICT_PLACEHOLDER__', dct), encoding='utf-8')
print('built', out, len(out.read_text(encoding='utf-8')), 'chars')
