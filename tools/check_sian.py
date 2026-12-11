# 시안 규칙 검사 스크립트 (SKILL.md 9-0). 표준 라이브러리만 쓴다.
import sys, os, re, json, glob
from html.parser import HTMLParser

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
USER_BP = {1440, 1280, 1024, 768, 640, 576, 425}
CMS_BP = {1599, 1400, 1280, 1000, 640, 450, 1600, 1401, 1281, 1001, 641, 451}
CAMEL = r'(bbsList|bbsView|commentArea|replyArea|designChk|designRadio|designFile|starRadio|inputFull|scrollTable|tbFixed|fontWtBold)'
COLOR_NAMES = 'primary|secondary|success|warning|danger|info|light|dark|gray'
RE_CLASS_OK = [
    re.compile(r'^[a-z][a-z0-9]*(_[a-z0-9]+){0,2}$'),
    re.compile(r'^btn-(line-|smth-)?(' + COLOR_NAMES + r')$'),
    re.compile(r'^btn-icon$'),
    re.compile(r'^(just-end|align-center|align-end)$'),
    re.compile(r'^' + CAMEL + r'(_[a-z]+)?$'),
]
RE_CLASS_SKIP = re.compile(r'^(icon-[a-z0-9-]+|bx|bx[sl]?-[a-z0-9-]+|swiper(-[a-z0-9-]+)?)$')
BAD_STATE = re.compile(r'^(is_.*|active|open|show|hide|is-.*)$')
# 예전 프로젝트(C:\DEV\sian)에서 옮겨 온 시안 — 예전 규칙으로 만들어 검사하지 않는다 (SIAN.md '옮겨 온 시안 5~17')
LEGACY_SIANS = {str(n) for n in range(5, 18)}
LEGACY_DIRS = ('/css/legacy/', '/js/legacy/', '/jsp/legacy/')

BAN_WORDS = ['여러분', '함께', '다양한', '새로운', '미래', '혁신', '성장', '가능성', '내일', '한 단계 더',
             '스마트한 솔루션', '모든 것을 한 곳에서', '당신의', 'Unlock', 'Seamless', 'Elevate', 'Empower']

def given_copy():
    """SIAN.md 의 '지정 문구' 절(화면설계서 · 사용자가 준 문구) 목록. 이 문장 안의 글은 금지 낱말 검사를 건너뛴다."""
    out, on = [], False
    try:
        lines = open(os.path.join(ROOT, 'SIAN.md'), encoding='utf-8').read().splitlines()
    except OSError:
        return out
    for ln in lines:
        if ln.startswith('#'):
            on = '지정 문구' in ln
        elif on and ln.strip().startswith('- '):
            out.append(ln.strip()[2:].strip().strip('"「」'))
    return out


GIVEN_COPY = given_copy()
RANGES = {'--tit_color': (14, 99), '--txt_strong': (10, 13), '--txt_color': (6.5, 9), '--txt_mute': (4.5, 5.5)}

errors = []


def err(path, line, rule, fix):
    errors.append(f'{os.path.relpath(path, ROOT)}:{line} — {rule} — {fix}')


def line_of(text, idx):
    return text.count('\n', 0, idx) + 1


def is_cms(path):
    p = path.replace('\\', '/')
    return '/css/cms/' in p or '/jsp/cms/' in p or '/js/cms/' in p


def strip_css_comments(text):
    # 주석을 같은 길이의 공백으로 바꿔 줄 번호를 지킨다 (단 /* ok */ 표시는 줄별로 따로 본다)
    return re.sub(r'/\*.*?\*/', lambda m: re.sub(r'[^\n]', ' ', m.group(0)), text, flags=re.S)


def css_blocks(text):
    """(prelude, 시작위치, 선언 문자열, 선언 시작위치) 목록. @규칙 안의 규칙도 돈다."""
    out, stack, buf_start = [], [], 0
    i = 0
    while i < len(text):
        c = text[i]
        if c == '{':
            stack.append((text[buf_start:i].strip(), buf_start, i + 1))
            buf_start = i + 1
        elif c == '}':
            if stack:
                pre, ps, ds = stack.pop()
                if not pre.startswith('@'):
                    out.append((pre, ps, text[ds:i], ds))
            buf_start = i + 1
        elif c == ';' and stack and stack[-1][0].startswith('@'):
            buf_start = i + 1
        i += 1
    return out


def root_tokens(text):
    m = re.search(r':root\s*\{(.*?)\}', text, re.S)
    if not m:
        return {}, None
    toks = dict(re.findall(r'(--[\w-]+)\s*:\s*([^;]+);', m.group(1)))
    return {k: v.strip() for k, v in toks.items()}, (m.start(), m.end())


def hex_rgb(v):
    v = v.strip().lstrip('#')
    if len(v) == 3:
        v = ''.join(ch * 2 for ch in v)
    if not re.fullmatch(r'[0-9a-fA-F]{6}', v):
        return None
    return tuple(int(v[i:i + 2], 16) / 255 for i in (0, 2, 4))


def lum(rgb):
    f = [x / 12.92 if x <= 0.03928 else ((x + 0.055) / 1.055) ** 2.4 for x in rgb]
    return .2126 * f[0] + .7152 * f[1] + .0722 * f[2]


def contrast(a, b):
    la, lb = sorted([lum(a), lum(b)], reverse=True)
    return (la + .05) / (lb + .05)


# ---------- CSS ----------
def check_css(path):
    raw = open(path, encoding='utf-8').read()
    lines = raw.split('\n')
    text = strip_css_comments(raw)
    cms = is_cms(path)
    name = os.path.basename(path)
    is_token_file = (name == 'layout.css' and '/sian_' in path.replace('\\', '/'))
    root_span = root_tokens(text)[1] if (is_token_file or '/css/common/' in path.replace('\\', '/')) else None

    def ok_line(ln):
        return '/* ok */' in lines[ln - 1]

    for m in re.finditer(r'display\s*:\s*grid', text):
        err(path, line_of(text, m.start()), '4-8 grid 금지', 'flex + flex-wrap 으로 바꾼다')
    for m in re.finditer(r'@media[^{]*', text):
        for n in re.findall(r'(\d+)px', m.group(0)):
            allowed = CMS_BP if cms else USER_BP
            if int(n) not in allowed:
                err(path, line_of(text, m.start()), '8-4 허용 밖 분기점 ' + n, '허용 분기점으로 바꾼다')

    # 토큰 밖 hex · px (사용자 시안 · 공통만)
    if not cms:
        for m in re.finditer(r'#[0-9a-fA-F]{3,8}\b|(?<![\w.-])(\d*\.?\d+)px', text):
            pos = m.start()
            if root_span and root_span[0] <= pos <= root_span[1]:
                continue
            ln = line_of(text, pos)
            if ok_line(ln):
                continue
            seg = text[text.rfind('\n', 0, pos) + 1: text.find('\n', pos)]
            if seg.lstrip().startswith('@media'):
                continue
            if m.group(0).startswith('#'):
                err(path, ln, '8-1 토큰 밖 hex 색', 'layout.css :root 토큰을 쓴다')
            elif m.group(1) not in ('0', '1'):
                err(path, ln, '8-1 토큰 밖 px 값 ' + m.group(0), '토큰(--space_* 등)을 쓰거나 예외면 /* ok */')

    if not is_token_file and re.search(r':root\s*\{', text) and not cms and '/css/common/' not in path.replace('\\', '/'):
        err(path, 1, '8-1 :root 는 layout.css 에만', '토큰을 layout.css 로 옮긴다')

    has_rm_global = os.path.exists(os.path.join(ROOT, 'css/common/reset.css')) and \
        'prefers-reduced-motion' in open(os.path.join(ROOT, 'css/common/reset.css'), encoding='utf-8').read()

    for pre, ps, decl, ds in css_blocks(text):
        sel_line = line_of(text, ps)
        # 클래스 이름
        for cm in re.finditer(r'\.(-?[A-Za-z_][\w-]*)', re.sub(r'\[[^\]]*\]|\([^)]*\)', '', pre)):
            check_class_name(path, sel_line, cm.group(1), css=True)
        # 표 칸 px 너비
        if re.search(r'(^|[\s>,])(th|col)(\b|[.:\[])', pre) and re.search(r'width\s*:\s*\d+px', decl):
            err(path, sel_line, '4-9 표 칸 px 너비', '% 로 바꾼다')
        for dm in re.finditer(r'([\w-]+)\s*:\s*([^;]+)', decl):
            prop, val = dm.group(1).strip(), dm.group(2).strip()
            ln = line_of(text, ds + dm.start())
            in_root = pre.strip() == ':root'
            if ok_line(ln) or cms:
                continue
            if prop == 'color' and not in_root:
                if 'rgba(' in val or not re.fullmatch(r'(var\(--[\w-]+\)|inherit|currentColor|currentcolor|transparent)(\s*!important)?', val):
                    err(path, ln, '8-1-1 글자색은 단계 토큰만 (' + val + ')', 'var(--tit_color|txt_strong|txt_color|txt_mute|txt_inv…) 로')
            if prop in ('transition', 'transition-property') and re.search(r'\ball\b', val):
                err(path, ln, '8-6 transition: all 금지', '움직일 속성만 적는다')
            if prop in ('transition', 'transition-property', 'animation', 'transition-duration',
                        'transition-timing-function', 'animation-duration', 'animation-timing-function', 'transition-delay'):
                v2 = re.sub(r'calc\(var\(--i\)\s*\*\s*\d+ms\)', '', val)
                v2 = re.sub(r'var\(--[\w-]+\)', '', v2)
                if re.search(r'(?<![\w-])\d*\.?\d+m?s\b', v2) and not re.fullmatch(r'0m?s', v2.strip()):
                    err(path, ln, '8-6 토큰 밖 시간 값 (' + val + ')', 'var(--dur_fast|base|slow)')
                if re.search(r'cubic-bezier|\bease(-in|-out|-in-out)?\b|\blinear\b', v2):
                    err(path, ln, '8-6 토큰 밖 곡선 (' + val + ')', 'var(--ease_out|ease_in)')
                if prop in ('transition', 'transition-property') and \
                        re.search(r'(^|[\s,])(width|height|top|left|right|bottom|margin[\w-]*|max-height)\b', val):
                    err(path, ln, '8-6 배치 값 애니메이션', 'transform 으로 바꾸거나 slidePanel·탭 막대면 /* ok */')
                if 'transform' in val and not has_rm_global:
                    err(path, ln, '8-6 움직임 줄이기 처리 없음', 'reset.css 에 prefers-reduced-motion 블록')
            if in_root and is_token_file:
                if 'cubic-bezier' in val:
                    nums = [float(x) for x in re.findall(r'-?\d*\.?\d+', val.split('cubic-bezier')[1])[:4]]
                    if len(nums) == 4 and (nums[1] > 1 or nums[3] > 1 or nums[1] < 0 or nums[3] < 0):
                        err(path, ln, '8-6 튕기는 곡선', '0~1 안의 값으로')
                if prop.startswith('--dur'):
                    t = re.match(r'(\d*\.?\d+)(m?s)', val)
                    if t and float(t.group(1)) * (1 if t.group(2) == 'ms' else 1000) > 500:
                        err(path, ln, '8-6 0.5초 넘는 시간', '320ms 안팎으로')

    if is_token_file:
        check_tokens(path, text)
    if name == 'reset.css' and '@view-transition' not in text:
        err(path, 1, '8-6-1 @view-transition 없음', '@view-transition { navigation: auto; } 추가')


def check_tokens(path, text):
    toks, _ = root_tokens(text)
    if not toks:
        err(path, 1, '8-1 :root 토큰 없음', 'layout.css 맨 위에 :root')
        return
    bg = hex_rgb(toks.get('--bg_color', '#ffffff')) or (1, 1, 1)
    for k, (lo, hi) in RANGES.items():
        c = hex_rgb(toks.get(k, ''))
        if not c:
            err(path, 1, f'8-1-1 {k} 없음(hex 로)', '토큰 추가')
            continue
        r = contrast(c, bg)
        if not (lo <= r <= hi + 0.05):
            err(path, 1, f'8-1-1 {k} 대비 {r:.2f}:1 (기준 {lo}~{hi})', '값을 조정')
    dark = hex_rgb(toks.get('--ad-dark', ''))
    if dark:
        for k, lo in (('--txt_inv', 12), ('--txt_inv_mute', 4.5)):
            c = hex_rgb(toks.get(k, ''))
            if c and contrast(c, dark) < lo:
                err(path, 1, f'8-1-1 {k} 어두운 면 대비 {contrast(c, dark):.2f}:1 < {lo}', '값을 조정')
    for k in ('--dur_fast', '--dur_base', '--dur_slow', '--ease_out', '--ease_in'):
        if k not in toks:
            err(path, 1, f'8-6-4 {k} 토큰 없음', '추가')


def check_class_name(path, ln, name, css=False):
    if is_cms(path):
        return
    p = path.replace('\\', '/')
    if '/sian_' not in p:
        return
    if RE_CLASS_SKIP.match(name):
        return
    if css and name.startswith('icon-'):
        err(path, ln, '4-7 시안 클래스가 icon- 으로 시작', '다른 이름으로')
        return
    if '__' in name or '--' in name:
        err(path, ln, '4-7 BEM 표기 ' + name, '소문자_언더바')
        return
    if BAD_STATE.match(name):
        err(path, ln, '4-7 상태 클래스 ' + name, '.on 이나 속성으로')
        return
    if not any(r.match(name) for r in RE_CLASS_OK):
        err(path, ln, '4-7 규칙 밖 클래스 이름 ' + name, 'references/naming.md 이름으로')


# ---------- JSP / HTML ----------
class Doc(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack, self.items = [], []
        self.main_depth = 0
        self.lists = []  # 아이콘 묶음 검사
        self.text_ctx = []

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        ln = self.getpos()[0]
        self.items.append(('start', tag, a, ln))
        if tag in ('ul', 'ol'):
            self.lists.append({'fam': set(), 'line': ln})
        if tag == 'i' and self.lists:
            cl = (a.get('class') or '').split()
            if any(c.startswith('icon-') for c in cl):
                self.lists[-1]['fam'].add('lucide')
            if 'bx' in cl and not any(c.startswith('bxl-') for c in cl):
                self.lists[-1]['fam'].add('box')
        if tag not in ('br', 'img', 'input', 'meta', 'link', 'col', 'hr', 'source', 'i'):
            self.stack.append(tag)
        if tag == 'main':
            self.main_depth += 1
        if tag == 'aside' and self.main_depth:
            self.items.append(('aside_in_main', tag, a, ln))
        self.text_ctx.append((tag, a.get('class', '')))

    def handle_endtag(self, tag):
        if tag in ('ul', 'ol') and self.lists:
            l = self.lists.pop()
            if len(l['fam']) > 1:
                self.items.append(('mixed', tag, {}, l['line']))
        if tag == 'main':
            self.main_depth -= 1
        if self.text_ctx:
            self.text_ctx.pop()

    def handle_data(self, data):
        if data.strip() and self.text_ctx:
            self.items.append(('text', self.text_ctx[-1], data.strip(), self.getpos()[0]))


def check_markup(path):
    raw = open(path, encoding='utf-8').read()
    text = re.sub(r'<%--.*?--%>', lambda m: re.sub(r'[^\n]', ' ', m.group(0)), raw, flags=re.S)
    text_nojsp = re.sub(r'<%.*?%>', lambda m: re.sub(r'[^\n]', ' ', m.group(0)), text, flags=re.S)
    for m in re.finditer(r'\sstyle\s*=', text_nojsp):
        err(path, line_of(text_nojsp, m.start()), '4-6 style 속성 금지', 'CSS 로 옮긴다')
    for m in re.finditer(r'<style\b', text_nojsp, re.I):
        err(path, line_of(text_nojsp, m.start()), '4-6 <style> 금지', 'CSS 파일로')
    for m in re.finditer(r'<script\b([^>]*)>(.*?)</script>', text_nojsp, re.S | re.I):
        if m.group(2).strip():
            err(path, line_of(text_nojsp, m.start()), '4-6 내용 있는 <script> 금지', 'js 파일로')
    for m in re.finditer(r'<[a-zA-Z][^>]*\s(on[a-z]+)\s*=', text_nojsp):
        err(path, line_of(text_nojsp, m.start()), '4-6 ' + m.group(1) + ' 속성 금지', 'js 에서 addEventListener')
    for m in re.finditer(r'\bbxs-[a-z]', text_nojsp):
        err(path, line_of(text_nojsp, m.start()), '4-10 채운 boxicons(bxs-) 금지', 'Lucide 선 아이콘 + 색·배경')
    for m in re.finditer(r'class\s*=\s*"([^"]*)"', text_nojsp):
        for c in m.group(1).split():
            if '${' in c or '<' in c:
                continue
            check_class_name(path, line_of(text_nojsp, m.start()), c)
    d = Doc()
    try:
        d.feed(re.sub(r'<%@[^%]*%>', '', text_nojsp))
    except Exception:
        pass
    for kind, tag, a, ln in d.items:
        if kind == 'aside_in_main':
            err(path, ln, '4-9 <main> 안 <aside>', '<section aria-labelledby> 로')
        elif kind == 'mixed':
            err(path, ln, '4-10 한 목록에 Lucide · boxicons 섞임', '한쪽 묶음으로')
        elif kind == 'text':
            t, cls = tag
            if t in ('h1', 'h2', 'h3', 'h4') or re.search(r'(^|[\s_])(tit|exp)(\s|$)|_tit\b|_exp\b', cls or ''):
                if a.strip() and any(a.strip() in g for g in GIVEN_COPY):
                    continue
                for w in BAN_WORDS:
                    if w in a:
                        err(path, ln, f'8-3 금지 낱말 "{w}"', 'references/content.md 1장 형식으로')
                if '!' in a:
                    err(path, ln, '8-3 제목·설명에 느낌표', '빼고 쓴다')
    check_bx_list(path, text_nojsp)


def sian_of(path):
    m = re.search(r'sian_(\d+)', path.replace('\\', '/'))
    return m.group(1) if m else None


def check_bx_list(path, text):
    n = sian_of(path)
    if not n:
        return
    used = set(re.findall(r'\bbx-[a-z0-9-]+', text))
    if used:
        design = os.path.join(ROOT, f'DESIGN-sian_{n}.md')
        listed = open(design, encoding='utf-8').read() if os.path.exists(design) else ''
        for u in used:
            if u not in listed:
                err(path, 1, f'4-10 boxicons {u} 가 DESIGN-sian_{n}.md 목록에 없음', 'Lucide 로 바꾸거나 이유를 적는다')
    if 'boxicons' in text and 'include/head' in path.replace('\\', '/'):
        allfiles = glob.glob(os.path.join(ROOT, f'jsp/sian_{n}/**/*.jsp'), recursive=True) + \
            glob.glob(os.path.join(ROOT, f'js/sian_{n}/**/*.js'), recursive=True)
        if not any(re.search(r'\bbx[l]?-', open(f, encoding='utf-8').read()) for f in allfiles):
            err(path, 1, '4-10 boxicons 를 쓰지 않는데 CSS 를 걸었음', 'boxicons link 를 뺀다')


# ---------- JS ----------
def check_js(path):
    text = open(path, encoding='utf-8').read()
    p = path.replace('\\', '/')
    if '/js/common/' in p:
        for m in re.finditer(r'classList\.(add|remove|toggle)\(([^)]*)\)', text):
            if p.endswith('boot.js') and "'js'" in m.group(2):
                continue
            err(path, line_of(text, m.start()), '4-4 공통 JS 상태 클래스', '속성(data-state·aria-*)으로')
    if '/js/sian_' in p:
        for m in re.finditer(r'\.hidden\s*=(?!=)|toggleAttribute\(\s*[\'"]hidden|(set|remove)Attribute\(\s*[\'"]hidden', text):
            err(path, line_of(text, m.start()), '8-6-2 hidden 직접 바꿈', 'App.show / App.hide 로')
    for m in re.finditer(r'\bbxs-[a-z]', text):
        err(path, line_of(text, m.start()), '4-10 채운 boxicons(bxs-) 금지', 'Lucide 선 아이콘')
    for m in re.finditer(r'class\s*=\s*\\?"([^"\\]*)\\?"', text):
        for c in m.group(1).split():
            if not re.fullmatch(r'[A-Za-z_][\w-]*', c):
                continue
            check_class_name(path, line_of(text, m.start()), c)
    check_bx_list(path, text)


def check_file(path):
    path = os.path.abspath(path)
    p = path.replace('\\', '/')
    if '/css/common/lib/' in p or '/.claude/' in p or '/tools/' in p:
        return
    if any(d in p for d in LEGACY_DIRS) or sian_of(p) in LEGACY_SIANS:
        return
    if not any(seg in p for seg in ('/jsp/', '/css/', '/js/', '/html/')):
        return
    if not os.path.exists(path):
        return
    ext = os.path.splitext(path)[1].lower()
    if ext == '.css':
        check_css(path)
    elif ext in ('.jsp', '.html'):
        check_markup(path)
    elif ext == '.js':
        check_js(path)


def check_all():
    for pat in ('jsp/**/*.jsp', 'html/**/*.html', 'css/**/*.css', 'js/**/*.js'):
        for f in glob.glob(os.path.join(ROOT, pat), recursive=True):
            check_file(f)
    sian_md = os.path.join(ROOT, 'SIAN.md')
    smd = open(sian_md, encoding='utf-8').read() if os.path.exists(sian_md) else ''
    for d in glob.glob(os.path.join(ROOT, 'css/sian_*')) + glob.glob(os.path.join(ROOT, 'jsp/sian_*')):
        n = sian_of(d)
        if not re.search(r'^\|\s*' + n + r'\s*\|', smd, re.M):
            err(sian_md, 1, f'5-2-1 시안 지도에 sian_{n} 없음', 'SIAN.md 시안 지도에 한 줄 추가')
    for idx in glob.glob(os.path.join(ROOT, 'jsp/sian_*/index.jsp')):
        if sian_of(idx) in LEGACY_SIANS:
            continue
        t = open(idx, encoding='utf-8').read()
        t2 = re.sub(r'<div[^>]*link_rolling.*', '', t, flags=re.S)
        n = len(re.findall(r'class="(?:[^"]*\s)?swiper(?=["\s])', t2))
        if n > 1:
            err(idx, 1, f'8-2-1 카드 슬라이드 {n}개', '메인에 하나만')


def report():
    if errors:
        seen = []
        for e in errors:
            if e not in seen:
                seen.append(e)
        sys.stderr.write('\n'.join(seen) + '\n')
        return 2
    return 0


def main():
    try:
        sys.stderr.reconfigure(encoding='utf-8')
    except Exception:
        pass
    args = sys.argv[1:]
    if args and args[0] == '--hook':
        try:
            data = json.load(sys.stdin)
        except Exception:
            data = {}
        if data.get('hook_event_name') == 'Stop' or 'stop_hook_active' in data:
            check_all()
            code = report()
            return 0 if data.get('stop_hook_active') else code
        fp = (data.get('tool_input') or {}).get('file_path', '')
        if fp and os.path.splitext(fp)[1].lower() in ('.jsp', '.html', '.css', '.js'):
            check_file(fp)
        return report()
    if not args or args[0] == '--all':
        check_all()
    else:
        for f in args:
            check_file(f)
    return report()


if __name__ == '__main__':
    sys.exit(main())
