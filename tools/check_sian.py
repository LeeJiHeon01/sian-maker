"""Rule checker for sian prototypes (sian-maker skill 9-0).

Usage:
  python tools/check_sian.py FILE...   check given files
  python tools/check_sian.py --all     check every skill-format sian
  python tools/check_sian.py --hook    read Claude Code hook JSON from stdin

Only "skill-format" sians are checked: folders whose css/sian_N/ has layout.css.
Older sians (tokens.css + components.css, project CLAUDE.md format) are skipped.
Exit code 2 when violations are found, 0 otherwise.
"""
import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ALLOWED_BP = {1440, 1280, 1024, 768, 640, 576, 425}
BANNED_WORDS = ['여러분', '함께', '다양한', '새로운', '미래', '혁신', '성장', '가능성', '내일',
                '한 단계 더', '스마트한 솔루션', '모든 것을 한 곳에서', 'Unlock', 'Seamless', 'Elevate', 'Empower']
BASE_CAMEL = {'bbsList', 'bbsView', 'bbsView_header', 'bbsView_tit', 'bbsView_info', 'bbsView_body',
              'bbsView_contents', 'bbsView_file', 'commentArea', 'replyArea', 'designChk', 'designRadio',
              'designFile', 'starRadio', 'inputFull', 'scrollTable', 'tbFixed', 'fontWtBold'}
HYPHEN_OK = re.compile(r'^(btn-[a-z-]+|just-end|align-center|align-end|bx|bx[sl]?-[a-z0-9-]+|swiper[a-z0-9-]*)$')
STATE_BAD = re.compile(r'^(is_|is-|active$|open$|show$|hide$)')

out = []


def rel(p):
    return os.path.relpath(p, ROOT).replace('\\', '/')


def add(path, line, rule, fix):
    out.append(f'{rel(path)}:{line} — {rule} — {fix}')


def sian_of(path):
    m = re.search(r'[\\/](?:css|js|jsp|html)[\\/](sian_\d+)[\\/]', path)
    return m.group(1) if m else None


def skill_format(sian):
    return os.path.exists(os.path.join(ROOT, 'css', sian, 'layout.css'))


def check_class_name(path, n, name):
    if not name or '${' in name or '<%' in name:
        return
    if '__' in name or '--' in name:
        add(path, n, f'클래스 "{name}" BEM 기호 (4-7)', '소문자 + 언더바로')
    elif '-' in name and not HYPHEN_OK.match(name):
        add(path, n, f'클래스 "{name}" 하이픈 (4-7)', 'btn-* · 정렬 유틸 밖은 언더바로')
    elif re.search(r'[A-Z]', name) and name not in BASE_CAMEL:
        add(path, n, f'클래스 "{name}" 카멜 (4-7)', '기준 CSS 부품 이름만 카멜')
    elif STATE_BAD.match(name):
        add(path, n, f'상태 클래스 "{name}" (4-7)', '.on 또는 속성(aria-* · data-state)으로')


def check_markup(path, text):
    in_main = False
    for n, line in enumerate(text.splitlines(), 1):
        if re.search(r'\sstyle\s*=', line):
            add(path, n, '인라인 style (4-6)', 'CSS 파일로 옮기기')
        if re.search(r'<style[\s>]', line):
            add(path, n, '<style> 태그 (4-6)', 'CSS 파일로 옮기기')
        if re.search(r'\son[a-z]+\s*=\s*["\']', line):
            add(path, n, '인라인 이벤트 속성 (4-6)', 'addEventListener 로')
        m = re.search(r'<script(?![^>]*\ssrc=)[^>]*>(.*)', line)
        if m and not re.match(r'\s*</script>', m.group(1)):
            add(path, n, '내용 있는 <script> (4-6)', 'js 파일로 옮기기')
        if '<main' in line:
            in_main = True
        if '</main>' in line:
            in_main = False
        if in_main and '<aside' in line:
            add(path, n, '<main> 안 <aside> (4-9)', 'section aria-labelledby 또는 div')
        for m in re.finditer(r'<(?:th|col)\b[^>]*(?:width\s*=\s*["\']?\d+(?:px)?["\'\s>]|width:\s*\d+px)', line):
            add(path, n, '표 칸 px 너비 (4-9)', '% 또는 width 유틸로')
        for m in re.finditer(r'\sclass\s*=\s*"([^"]*)"', line):
            for name in m.group(1).split():
                check_class_name(path, n, name)


def strip_comments(text):
    return re.sub(r'/\*.*?\*/', lambda m: '\n' * m.group(0).count('\n'), text, flags=re.S)


def check_css(path, text):
    is_token_file = os.path.basename(path) == 'layout.css'
    lines = text.splitlines()
    clean = strip_comments(text).splitlines()
    in_root = False
    for n, (raw, line) in enumerate(zip(lines, clean), 1):
        if re.search(r':root\b', line):
            in_root = True
        if in_root and '}' in line:
            in_root = False
            continue
        if re.search(r'display\s*:\s*(inline-)?grid', line):
            add(path, n, 'display: grid (4-8)', 'flex 로')
        for m in re.finditer(r'@media[^{]*?(max|min)-width\s*:\s*(\d+)px', line):
            if int(m.group(2)) not in ALLOWED_BP:
                add(path, n, f'허용 밖 분기점 {m.group(2)}px (8-4)', '1440 · 1280 · 1024 · 768 · 640 · 576 · 425 중에서')
        if '/* ok */' in raw or (is_token_file and in_root):
            continue
        if re.search(r'#[0-9a-fA-F]{3,8}\b', line) and not re.search(r'url\(', line):
            add(path, n, 'hex 색 (8-1)', ':root 토큰으로')
        if '@media' not in line:
            for m in re.finditer(r'(?<![\w.-])(\d+(?:\.\d+)?)px', line):
                if float(m.group(1)) > 1:
                    add(path, n, f'px 값 {m.group(0)} (8-1)', ':root 토큰으로 (예외는 줄 끝 /* ok */)')
                    break
        for m in re.finditer(r'\.([A-Za-z_][\w-]*)', re.sub(r'url\([^)]*\)|\d+\.\d+', '', line.split('{')[0]) if '{' in line else ''):
            check_class_name(path, n, m.group(1))


def check_js(path, text):
    if os.path.basename(path) in ('core.js', 'kit.js'):
        for n, line in enumerate(text.splitlines(), 1):
            if re.search(r'classList\.(add|remove|toggle)', line):
                add(path, n, '공통 JS 상태 클래스 (4-4)', '속성(aria-* · data-state · hidden)으로')
    for n, line in enumerate(text.splitlines(), 1):
        for m in re.finditer(r'class="([^"$]*)"', line):
            for name in m.group(1).split():
                if "'" in name or '+' in name:
                    continue
                check_class_name(path, n, name)


_DOC_TEXT = None


def doc_text():
    """Text of design-doc HTML under doc/ (phrases copied verbatim from it are allowed)."""
    global _DOC_TEXT
    if _DOC_TEXT is None:
        parts = []
        for dp, _, files in os.walk(os.path.join(ROOT, 'doc')):
            for f in files:
                if f.endswith('.html'):
                    t = open(os.path.join(dp, f), encoding='utf-8', errors='ignore').read()
                    parts.append(re.sub(r'\s+', ' ', re.sub(r'<[^>]+>', ' ', t)))
        _DOC_TEXT = ' '.join(parts)
    return _DOC_TEXT


def check_words(path, text):
    for n, line in enumerate(text.splitlines(), 1):
        if re.search(r'<(h[1-6]|p)\b', line) or 'main_tit' in line or 'main_exp' in line:
            body = re.sub(r'<[^>]+>', ' ', line)
            plain = re.sub(r'\s+', ' ', body).strip()
            if plain and plain in doc_text():
                continue
            for w in BANNED_WORDS:
                if w in body:
                    add(path, n, f'금지 낱말 "{w}" (content 1장)', '누가 · 무엇을 · 언제까지 형식으로')


def check_file(path):
    sian = sian_of(path)
    if not sian or not skill_format(sian) or not os.path.exists(path):
        return
    try:
        text = open(path, encoding='utf-8').read()
    except (OSError, UnicodeDecodeError):
        return
    ext = os.path.splitext(path)[1].lower()
    if ext in ('.jsp', '.html'):
        check_markup(path, text)
        check_words(path, text)
    elif ext == '.css':
        check_css(path, text)
    elif ext == '.js':
        check_js(path, text)


def skill_sians():
    css = os.path.join(ROOT, 'css')
    return sorted(d for d in os.listdir(css) if d.startswith('sian_') and skill_format(d))


def check_all():
    for sian in skill_sians():
        for top in ('css', 'js', 'jsp', 'html'):
            base = os.path.join(ROOT, top, sian)
            for dp, _, files in os.walk(base):
                for f in files:
                    check_file(os.path.join(dp, f))
        main = os.path.join(ROOT, 'js', sian, 'main.js')
        if os.path.exists(main):
            n = len(re.findall(r'new Swiper\(', open(main, encoding='utf-8').read()))
            if n > 1:
                add(main, 1, f'메인 카드 슬라이드 {n}개 (8-2-1)', '메인 카드 슬라이드는 1개만')
    sian_md = os.path.join(ROOT, 'SIAN.md')
    text = open(sian_md, encoding='utf-8').read() if os.path.exists(sian_md) else ''
    nums = set(re.findall(r'^\|\s*(\d+)\s*\|', text, flags=re.M))
    for d in os.listdir(os.path.join(ROOT, 'css')):
        m = re.match(r'sian_(\d+)$', d)
        if m and m.group(1) not in nums:
            add(sian_md, 1, f'시안 지도에 {d} 없음 (5-2-1)', 'SIAN.md 시안 지도에 한 줄 추가')


def main():
    sys.stderr.reconfigure(encoding='utf-8')
    args = sys.argv[1:]
    if args and args[0] == '--hook':
        try:
            data = json.load(sys.stdin)
        except ValueError:
            data = {}
        if data.get('hook_event_name') == 'Stop' or 'stop_hook_active' in data:
            check_all()
            if data.get('stop_hook_active'):
                if out:
                    sys.stderr.write('\n'.join(out) + '\n')
                return 0
        else:
            fp = (data.get('tool_input') or {}).get('file_path', '')
            if fp.lower().endswith(('.jsp', '.html', '.css', '.js')):
                check_file(os.path.abspath(fp))
    elif args and args[0] == '--all':
        check_all()
    else:
        for a in args:
            check_file(os.path.abspath(a))
    if out:
        sys.stderr.write('\n'.join(out) + '\n')
        return 2
    return 0


if __name__ == '__main__':
    sys.exit(main())
