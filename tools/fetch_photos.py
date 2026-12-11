# -*- coding: utf-8 -*-
"""시안 사진 받기 (references/content.md 3-1). images.unsplash.com 에서만 받는다.
목록 파일(TSV, 한 줄에 '저장경로<TAB>photo-xxxx<TAB>너비')을 읽어 img/ 아래에 jpg 로 저장한다.
사진은 브라우저로 Unsplash 무료(license=free) 검색 결과에서 고른다. 사용법: python tools/fetch_photos.py 목록.tsv
"""
import os
import re
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IMG = os.path.join(ROOT, 'img')


def fetch(dest, photo, width):
    if not re.fullmatch(r'photo-[0-9]+-[0-9a-f]+', photo):
        raise ValueError('photo id 형식이 아님: ' + photo)
    path = os.path.normpath(os.path.join(IMG, dest))
    if not path.startswith(IMG + os.sep) or not path.endswith('.jpg'):
        raise ValueError('img/ 아래 .jpg 로만 저장: ' + dest)
    url = 'https://images.unsplash.com/%s?w=%d&q=80&fm=jpg&fit=crop' % (photo, int(width))
    with urllib.request.urlopen(url, timeout=30) as r:
        data = r.read()
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'wb') as f:
        f.write(data)
    print('saved', dest, len(data) // 1024, 'KB')


def main():
    for line in open(sys.argv[1], encoding='utf-8'):
        line = line.strip()
        if line and not line.startswith('#'):
            dest, photo, width = line.split('\t')[:3]
            fetch(dest, photo, width)


if __name__ == '__main__':
    main()
