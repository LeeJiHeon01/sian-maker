# 시안 2 서브 화면 생성 (시안 1 생성 스크립트와 화면 · 본문 구조가 같고 헤더 · 서브 틀 · 사진만 다르다) : 메뉴 표 → 헤더 · 확인 창 · 서브 틀(위치 띠 · 제목 · 상자 탭) + 화면별 본문 JSP를 만든다. 틀을 고칠 때는 이 파일을 고쳐 다시 실행한다.
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CTX = '${pageContext.request.contextPath}'
BASE = CTX + '/jsp/sian_2/'
IMG = CTX + '/img/sian_2/'
BANNER = {'about': 'banner-about', 'course': 'banner-course', 'space': 'banner-space', 'club': 'banner-club', 'community': 'banner-community'}
ARROW = '<i class="icon-arrow-right" aria-hidden="true"></i>'


def ic(n):
    return f'<i class="icon-{n}" aria-hidden="true"></i>'


# (키, 이름, 한 줄 설명, [(하위 키, 이름, 경로)])
MENU = [
    ('about', '학습관 소개', '운영 목적과 층별 시설, 찾아오는 길을 안내합니다.', [
        ('greeting', '인사말', 'about/greeting/greeting'), ('history', '연혁', 'about/history/history'),
        ('facility', '시설 안내', 'about/facility/facility'), ('location', '오시는 길', 'about/location/location')]),
    ('course', '강좌 신청', '학기별 정규 강좌와 특강을 찾아 신청합니다.', [
        ('regular', '정규 강좌', 'course/regular/regularList'), ('oneday', '원데이 특강', 'course/oneday/onedayList'),
        ('online', '온라인 강좌', 'course/online/onlineList'), ('guide', '수강 신청 안내', 'course/guide/guide')]),
    ('space', '학습 공간', '세미나실 · 공작실 · 조리실습실 대관을 신청합니다.', [
        ('space', '공간 안내', 'space/space/space'), ('rental', '대관 신청', 'space/rental/rentalForm'),
        ('rentalStatus', '대관 현황', 'space/status/rentalStatus')]),
    ('club', '학습 동아리', '수강생이 꾸리는 동아리를 찾고 등록합니다.', [
        ('club', '동아리 찾기', 'club/club/clubList'), ('clubForm', '동아리 등록', 'club/register/clubForm'),
        ('clubNews', '활동 소식', 'club/news/clubNewsList')]),
    ('community', '알림 마당', '공지와 학습 자료, 자주 묻는 질문을 모았습니다.', [
        ('notice', '공지사항', 'community/notice/noticeList'), ('archive', '학습 자료실', 'community/archive/archiveList'),
        ('faq', '자주 묻는 질문', 'community/faq/faq'), ('qna', '묻고 답하기', 'community/qna/qnaList')]),
    ('mypage', '마이페이지', '수강 · 대관 내역과 회원 정보를 확인합니다.', [
        ('myCourse', '수강 내역', 'mypage/course/myCourse'), ('myRental', '대관 내역', 'mypage/rental/myRental'),
        ('myInfo', '회원정보 수정', 'mypage/info/myInfo')]),
]
EXTRA = [
    ('member', '회원', '', [('login', '로그인', 'member/login/login'), ('join', '회원가입', 'member/join/join'),
                         ('find', '아이디 · 비밀번호 찾기', 'member/find/find')]),
    ('help', '이용 도움', '', [('search', '통합검색', 'help/search/search'), ('sitemap', '사이트맵', 'help/sitemap/sitemap'),
                           ('policy', '개인정보처리방침', 'help/policy/policy'), ('terms', '이용약관', 'help/terms/terms')]),
]
GROUPS = {g[0]: g for g in MENU + EXTRA}


def href(path):
    return BASE + path + '.jsp'


SUB = {}
for g in MENU + EXTRA:
    for s in g[3]:
        SUB[s[0]] = (g[0], s[1], s[2])


def link(key):
    return href(SUB[key][2])


# ---------------------------------------------------------------- 헤더 · 확인 창
def build_header():
    gnb, allm = [], []
    for i, (gk, gname, gexp, subs) in enumerate(MENU, 1):
        items = ''.join(f'<li><a href="{href(p)}" data-menu="{k}">{n}{ic("arrow-right")}</a></li>' for k, n, p in subs)
        gnb.append(f'''				<li>
					<button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_menu_{i}">{gname}{ic("chevron-down")}</button>
					<div class="sub_menu" id="sub_menu_{i}" hidden>
						<div class="sub_menu_head"><p>{gexp}</p></div>
						<ul class="sub_menu_list">{items}</ul>
					</div>
				</li>''')
        links = ''.join(f'<li><a href="{href(p)}">{n}</a></li>' for k, n, p in subs)
        allm.append(f'			<section aria-labelledby="all_tit_{i}"><h2 id="all_tit_{i}">{gname}</h2><ul class="all_sub">{links}</ul></section>')
    logo = f'<img src="{IMG}logo_mark.svg" alt="" width="40" height="40">'
    nl = chr(10)
    return f'''<%-- 시안 2 머리 : 본문 바로가기 · 유틸 줄 · 주 메뉴(항목별 카드 하위 메뉴) · 검색 · 전체 메뉴 버튼 · 오른쪽 서랍 전체 메뉴 (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap" id="page_top">
	<div class="util_bar">
		<div class="inner">
			<p>{ic("clock")}<strong>오늘 09:00 ~ 22:00 운영</strong><span>· 토 09:00 ~ 18:00 · 일 · 공휴일 휴관</span></p>
			<ul class="top_menu">
				<li><a href="{link('login')}" data-login-link>로그인</a></li>
				<li><a href="{link('join')}" data-join-link>회원가입</a></li>
				<li><a href="{link('sitemap')}">사이트맵</a></li>
			</ul>
		</div>
	</div>
	<div class="header_main">
		<div class="inner">
			<a class="logo" href="{BASE}index.jsp">{logo}<span class="logo_txt"><strong>가람시 평생학습관</strong><span>시민 누구나 배우는 곳</span></span></a>
			<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
				<ul>
{nl.join(gnb)}
				</ul>
			</nav>
			<div class="util_menu">
				<a href="{link('search')}" class="search_btn" aria-label="강좌 · 공간 검색">{ic("search")}<span>강좌 · 공간 검색</span></a>
				<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체메뉴 열기" aria-expanded="false" aria-controls="all_menu">{ic("menu")}</button>
			</div>
		</div>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer data-dim-close role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_sheet">
		<div class="all_menu_top">
			<a class="logo" href="{BASE}index.jsp">{logo}<span class="logo_txt"><strong>가람시 평생학습관</strong></span></a>
			<button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기">{ic("x")}</button>
		</div>
		<nav class="all_menu_body" aria-label="전체 메뉴 목록">
{nl.join(allm)}
		</nav>
		<div class="all_menu_foot"><a href="{link('login')}" data-login-link>로그인</a><a href="{link('join')}" data-join-link>회원가입</a></div>
	</div>
</div>
'''


CONFIRM = '''<%-- 시안 2 확인 창 : UI.confirm(문장, 버튼 글자, 위험) 이 쓴다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<div class="popup_dim" id="confirm_pop" data-layer role="alertdialog" aria-modal="true" aria-labelledby="confirm_tit" aria-describedby="confirm_msg" hidden>
	<div class="popup_box">
		<div class="popup_body">
			<h2 class="popup_tit" id="confirm_tit">확인해 주세요</h2>
			<p id="confirm_msg" data-confirm-msg></p>
		</div>
		<div class="btn_wrap">
			<button type="button" class="btn btn-line-dark" data-confirm-no>취소</button>
			<button type="button" class="btn btn-primary" data-confirm-ok>확인</button>
		</div>
	</div>
</div>
'''


# ---------------------------------------------------------------- 서브 틀
def sub_top(sub_key, title, exp):
    gk = SUB[sub_key][0]
    g = GROUPS[gk]
    crumbs = f'<li><a href="{BASE}index.jsp">{ic("house")}<span class="sr_only">홈</span></a></li><li><a href="{href(g[3][0][2])}">{g[1]}</a></li>'
    if title != SUB[sub_key][1]:
        crumbs += f'<li><a href="{link(sub_key)}">{SUB[sub_key][1]}</a></li><li aria-current="page">{title}</li>'
    else:
        crumbs += f'<li aria-current="page">{title}</li>'
    groups = ''.join(f'<li><a href="{href(m[3][0][2])}"' + (' aria-current="page"' if m[0] == gk else '') + f'>{m[1]}</a></li>' for m in MENU)
    subs = ''.join(f'<li><a href="{href(p)}" data-menu="{k}">{n}</a></li>' for k, n, p in g[3])
    photo = f'<div class="sub_photo"><img src="{IMG}{BANNER[gk]}.jpg" alt="" width="1600" height="900"></div>' if gk in BANNER else ''
    return f'''	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol>{crumbs}</ol></nav>
				<p class="sub_cate">{g[1]}</p>
				<h1 class="sub_tit">{title}</h1>
				<p class="sub_exp">{exp}</p>
			</div>
			{photo}
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="{g[1]} 메뉴 이동">
				<a href="{BASE}index.jsp" class="sub_home" aria-label="홈으로">{ic("house")}</a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">{g[1]}{ic("chevron-down")}</button><ul class="sub_drop_list" id="drop_g" hidden>{groups}</ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">{SUB[sub_key][1]}{ic("chevron-down")}</button><ul class="sub_drop_list" id="drop_s" hidden>{subs}</ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄">{ic('printer')}</button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사">{ic('link')}</button>
				</div>
			</nav>
		</div>
	</div>'''


def page(path, key, title, exp, body, css=('sub', 'board'), js=True, narrow=False, doc_title=None):
    depth_js = f'\n<script defer src="{CTX}/js/sian_2/{path}.js"></script>' if js else ''
    links = '\n'.join(f'<link rel="stylesheet" href="{CTX}/css/sian_2/{c}.css">' for c in css)
    inner = 'inner narrow' if narrow else 'inner'
    t = doc_title or title
    return f'''<%-- 시안 2 {title} : {exp} (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>{t} | 가람시 평생학습관</title>
{links}{depth_js}
</head>
<body data-page="{key}" data-ctx="{CTX}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
{sub_top(key, title, exp)}
	<div class="sub_con">
		<div class="{inner}">
{body}
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
'''


# ---------------------------------------------------------------- 자주 쓰는 본문 조각
def search_box(placeholder, opts=None, chips=True):
    sel = ''
    if opts:
        o = ''.join(f'<option value="{v}">{n}</option>' for v, n in opts)
        sel = f'<label for="search_field" class="sr_only">검색 범위</label><select id="search_field" class="form_select">{o}</select>'
    ch = '\n\t\t\t\t<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>' if chips else ''
    return f'''			<form class="search_box" id="search_form" role="search">{ch}
				<div class="inner_search">
					{sel}<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="{placeholder}">
					<button type="submit" class="btn btn-dark">{ic('search')}검색</button>
				</div>
			</form>'''


def bbs_top(extra=''):
    return f'''			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>{extra}
			</div>'''


LIST_CARD = '''			<ul class="card_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>'''

LIST_UL = '''			<ul class="bbs_type_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>'''


def board_table(caption, cols=('번호', '분류', '제목', '작성', '등록일', '조회')):
    widths = ['width10', 'width10', '', 'width15', 'width15', 'width10']
    cls = ['m_hide', 'pc_col', '', 'pc_col', '', 'm_hide']
    colg = '\n'.join(f'\t\t\t\t\t\t<col class="{w}">' if w else '\t\t\t\t\t\t<col>' for w in widths)
    th = '\n'.join(f'\t\t\t\t\t\t\t<th scope="col"{(" class=" + chr(34) + c + chr(34)) if c else ""}>{n}</th>' for n, c in zip(cols, cls))
    return f'''			<div class="tb_wrap">
				<table class="bbsList">
					<caption class="sr_only">{caption}</caption>
					<colgroup>
{colg}
					</colgroup>
					<thead>
						<tr>
{th}
						</tr>
					</thead>
					<tbody id="list" aria-live="polite"></tbody>
				</table>
			</div>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>'''


def view_box():
    return '''			<article class="bbsView" id="view" aria-live="polite"></article>
			<dl class="view_paging" id="view_paging"></dl>
			<div class="btn_wrap">
				<div class="btn_left"><a href="#" class="btn btn-line-dark" id="to_list">목록</a></div>
				<div class="btn_right" id="view_btns"></div>
			</div>'''


def agree_block(name, title, text, need=True):
    req = ' required data-agree' if need else ' data-agree'
    tag = '<span class="need">[필수]</span>' if need else '<span class="need opt">[선택]</span>'
    return f'''					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="{name}" name="{name}"{req} data-label="{title}"><label for="{name}">{tag}{title}</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="{name}_body"><span>내용 보기</span>{ic('chevron-down')}</button>
						</div>
						<div class="policy_body" id="{name}_body" hidden><div tabindex="0">{text}</div></div>
					</div>'''


PRIV = '수집 항목: 이름 · 휴대전화 · 이메일<br>수집 목적: 신청 확인 · 일정 안내 문자 발송<br>보유 기간: 신청한 학기가 끝나고 1년<br>동의하지 않을 수 있으며, 동의하지 않으면 신청할 수 없습니다.'


def agree_wrap(*blocks):
    return '''				<div class="policy_wrap" data-agree-wrap>
					<div class="policy_all"><span class="designChk"><input type="checkbox" id="agree_all" data-agree-all><label for="agree_all">아래 내용에 모두 동의합니다</label></span></div>
''' + '\n'.join(blocks) + '''
				</div>'''


def dl_row(label, field, need=True, twin=False, small=''):
    mk = '<span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span>' if need else ''
    sm = f'<small>{small}</small>' if small else ''
    cls = 'dl_tb dl_tb_twin' if twin else 'dl_tb'
    return f'<dl class="{cls}"><dt>{label}{mk}{sm}</dt><dd>{field}</dd></dl>'


def row(*dls):
    return '\t\t\t\t\t<div class="dl_tb_row">' + ''.join(dls) + '</div>'


def steps(names):
    li = ''.join(f'<li{" aria-current=" + chr(34) + "step" + chr(34) if i == 0 else ""}>{n}</li>' for i, n in enumerate(names))
    return f'\t\t\t<ol class="step_list" aria-label="진행 단계">{li}</ol>'


def done_panel(tit, msg, btns):
    return f'''			<section class="step_panel" id="step_done" hidden aria-labelledby="done_tit">
				<div class="done_box">
					{ic('circle-check')}
					<h2 id="done_tit" class="step_tit">{tit}</h2>
					<p>{msg}</p>
					<dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
					<div class="dl_tb_group" id="done_sum"></div>
					<div class="btn_wrap"><div class="btn_right">{btns}</div></div>
				</div>
			</section>'''


B = {}

# ---------------------------------------------------------------- 학습관 소개
B['greeting'] = f'''			<section class="quote_box" aria-labelledby="greet_q">
				<h2 id="greet_q" class="sr_only">관장 인사</h2>
				{ic('quote')}
				<blockquote><p>배우러 오는 길이 가까워야 배움이 오래 갑니다. 가람시 평생학습관은 퇴근길과 장 보러 가는 길에 들르는 동네 학습관이 되려고 합니다.</p></blockquote>
			</section>
			<div class="greet_con">
				<div>
					<p>2009년 구 가람세무서 건물을 고쳐 문을 연 학습관은 올해로 열여덟 해째 시민 강좌를 열고 있습니다. 지난해에는 강좌 186개에 시민 9,412명이 다녀갔고, 그중 절반이 평일 저녁과 주말 강좌였습니다.</p>
					<p>강좌를 마친 분들이 동아리를 만들고, 동아리 회원이 다시 강사가 되는 일이 늘고 있습니다. 그림책 할머니 · 할아버지 18명, 디지털 도우미단 7명이 그렇게 생겼습니다.</p>
				</div>
				<div>
					<p>2027년에는 공작실과 조리실습실 대관 시간을 밤 9시까지 늘리고, 어르신 디지털 강좌를 동 주민센터 네 곳으로 찾아가는 강좌로 넓힙니다. 궁금한 점과 바라는 강좌는 묻고 답하기에 남겨 주세요.</p>
					<p class="greet_sign">가람시 평생학습관장<strong>문○○</strong></p>
				</div>
			</div>
			<section class="sub_sec" aria-labelledby="goal_tit">
				<h2 class="sm_tit" id="goal_tit">운영 원칙</h2>
				<ol class="num_list">
					<li><b>01</b><strong>가까운 시간</strong><p>강좌의 절반 이상을 평일 저녁과 주말에 엽니다.</p></li>
					<li><b>02</b><strong>부담 없는 비용</strong><p>한 시간 수강료를 1,500원 안쪽으로 맞추고, 감면 대상은 절반 이하로 받습니다.</p></li>
					<li><b>03</b><strong>배운 것을 나누기</strong><p>수강생 동아리 등록과 활동비를 지원하고, 회원이 강사로 설 수 있게 돕습니다.</p></li>
				</ol>
			</section>'''

B['history'] = '''			<div class="history_tab" role="tablist" aria-label="연대 고르기" id="history_tab">
				<button type="button" role="tab" id="ht_2020" aria-controls="hp_2020" aria-selected="true" data-tab="2020">2020년대</button>
				<button type="button" role="tab" id="ht_2010" aria-controls="hp_2010" aria-selected="false" tabindex="-1" data-tab="2010">2010년대</button>
				<button type="button" role="tab" id="ht_2000" aria-controls="hp_2000" aria-selected="false" tabindex="-1" data-tab="2000">2000년대</button>
			</div>
			<div role="tabpanel" id="hp_2020" aria-labelledby="ht_2020" tabindex="0">
				<dl class="history_list">
					<div><dt>2026</dt><dd><ul><li><span>11월</span>평생학습 실태 조사 (시민 1,512명 응답)</li><li><span>09월</span>디지털 학습실 PC 20대 교체</li><li><span>03월</span>원데이 특강 상설 운영 시작</li></ul></dd></div>
					<div><dt>2024</dt><dd><ul><li><span>10월</span>디지털 도우미단 발족</li><li><span>05월</span>온라인 강좌 서비스 열기</li></ul></dd></div>
					<div><dt>2022</dt><dd><ul><li><span>07월</span>옥상 텃밭 열두 상자 조성</li><li><span>02월</span>공작실 집진 설비 설치</li></ul></dd></div>
					<div><dt>2020</dt><dd><ul><li><span>06월</span>비대면 강좌 첫 운영 (강좌 14개)</li></ul></dd></div>
				</dl>
			</div>
			<div role="tabpanel" id="hp_2010" aria-labelledby="ht_2010" tabindex="0" hidden>
				<dl class="history_list">
					<div><dt>2019</dt><dd><ul><li><span>04월</span>그림책 할머니 · 할아버지 양성 과정 시작</li></ul></dd></div>
					<div><dt>2017</dt><dd><ul><li><span>11월</span>4층 소강당 증축 (120석)</li><li><span>03월</span>가람 시니어 합창단 창단</li></ul></dd></div>
					<div><dt>2014</dt><dd><ul><li><span>09월</span>학습 동아리 등록 제도 시작</li></ul></dd></div>
					<div><dt>2011</dt><dd><ul><li><span>05월</span>조리실습실 열기</li></ul></dd></div>
				</dl>
			</div>
			<div role="tabpanel" id="hp_2000" aria-labelledby="ht_2000" tabindex="0" hidden>
				<dl class="history_list">
					<div><dt>2009</dt><dd><ul><li><span>10월</span>가람시 평생학습관 개관 (구 가람세무서 건물)</li><li><span>10월</span>첫 학기 강좌 22개 운영</li></ul></dd></div>
					<div><dt>2008</dt><dd><ul><li><span>12월</span>가람시 평생학습관 설치 조례 제정</li></ul></dd></div>
				</dl>
			</div>'''

FLOORS = [
    ('4', [('소강당', '120석 · 무대 · 음향', 'key wide'), ('준비실', '', ''), ('계단 · 승강기', '', 'core')], [('소강당', '120석', '무대 · 음향 · 무선 마이크 4개')]),
    ('3', [('디지털 학습실', 'PC 20대', 'key'), ('동아리방 A', '8석', ''), ('동아리방 B', '10석', ''), ('계단 · 승강기', '', 'core')], [('디지털 학습실', 'PC 20대', '프린터 · 전자칠판'), ('동아리방 A · B', '8석 · 10석', '등록 동아리만 예약')]),
    ('2', [('세미나실 1', '24석', 'key'), ('세미나실 2', '16석', 'key'), ('학습 사무실', '', ''), ('계단 · 승강기', '', 'core')], [('세미나실 1', '24석', '빔프로젝터 · 화이트보드'), ('세미나실 2', '16석', '대형 모니터'), ('학습 사무실', '-', '수강 · 동아리 상담')]),
    ('1', [('안내데스크', '', ''), ('공작실', '12석', 'key'), ('조리실습실', '14석', 'key'), ('계단 · 승강기', '', 'core')], [('안내데스크', '-', '수강료 납부 · 주차 확인'), ('공작실', '12석', '작업대 6개 · 집진기'), ('조리실습실', '14석', '조리대 7개 · 오븐 2대')]),
]


FLOOR_PHOTO = {'4': 'space-hall', '3': 'space-lab', '2': 'space-seminar', '1': 'space-workshop'}


def facility_body():
    tabs = ''.join(f'<button type="button" role="tab" id="ft_{f}" aria-controls="fp_{f}" aria-selected="{"true" if i == 0 else "false"}"{" tabindex=" + chr(34) + "-1" + chr(34) if i else ""} data-tab="{f}">{f}층</button>' for i, (f, _, _) in enumerate(FLOORS))
    panels = []
    for i, (f, rooms, rows) in enumerate(FLOORS):
        r = ''.join(f'<div class="floor_room {c}"><strong>{n}</strong>{s}</div>'.replace('floor_room "', 'floor_room"') for n, s, c in rooms)
        tr = ''.join(f'<tr><th scope="row">{a}</th><td class="tac">{b}</td><td>{c}</td></tr>' for a, b, c in rows)
        panels.append(f'''			<div role="tabpanel" id="fp_{f}" aria-labelledby="ft_{f}" tabindex="0"{" hidden" if i else ""}>
				<div class="floor_photo"><img src="{IMG}{FLOOR_PHOTO[f]}.jpg" alt="" loading="lazy"></div>
				<div class="floor_con">
					<div class="floor_map" role="img" aria-label="{f}층 도면: {', '.join(n for n, _, c in rooms if c != 'core')}">{r}</div>
					<div class="floor_info">
						<h2 class="sm_tit">{f}층 공간</h2>
						<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">{f}층 공간 목록</caption><colgroup><col class="width30"><col class="width20"><col></colgroup>
							<thead><tr><th scope="col">공간</th><th scope="col">규모</th><th scope="col">갖춘 것</th></tr></thead><tbody>{tr}</tbody></table></div>
						<div class="btn_wrap"><div class="btn_right"><a href="{link('rental')}" class="btn btn-dark">대관 신청{ARROW}</a></div></div>
					</div>
				</div>
			</div>''')
    return f'''			<div class="floor_tab" role="tablist" aria-label="층 고르기" id="floor_tab">{tabs}</div>
''' + '\n'.join(panels) + '''
			<section class="sub_sec" aria-labelledby="use_tit">
				<h2 class="sm_tit" id="use_tit">이용 시간</h2>
				<div class="exp_wrap"><p class="exp_txt mark">평일 09:00 ~ 22:00 · 토 09:00 ~ 18:00 · 일요일과 공휴일 휴관</p><p class="exp_txt">승강기는 1 · 2호기 두 대, 휠체어 화장실은 층마다 있습니다.</p></div>
			</section>'''


B['facility'] = facility_body()

B['location'] = f'''			<div class="map_box" role="img" aria-label="약도: 배움로와 가람천로가 만나는 곳 북쪽에 학습관이 있습니다">
				<span class="map_road h1"></span><span class="map_road v1"></span><span class="map_road v2"></span>
				<span class="map_label l1">배움로</span><span class="map_label l2">가람천로</span>
				<span class="map_pin"><span>가람시 평생학습관</span>{ic('map-pin')}</span>
			</div>
			<div class="addr_bar">
				<strong>(12345) 가람시 배움로 48</strong><span>대표 전화 031-555-2740</span>
				<button type="button" class="btn btn-line-dark sm" data-copy-url="가람시 배움로 48 가람시 평생학습관" data-copy-msg="주소를 복사했습니다.">{ic('copy')}주소 복사</button>
			</div>
			<div class="twin_con sub_sec">
				<section aria-labelledby="bus_tit">
					<h2 class="sm_tit" id="bus_tit">대중교통</h2>
					<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">대중교통으로 오는 길</caption><colgroup><col class="width25"><col></colgroup><tbody>
						<tr><th scope="row">시내버스</th><td>「평생학습관 · 가람천」 정류장 하차 — 12, 31, 31-1, 740번</td></tr>
						<tr><th scope="row">마을버스</th><td>「배움로 입구」 정류장 하차 — 가람 3번</td></tr>
						<tr><th scope="row">지하철</th><td>가람역 2번 출구에서 걸어서 9분 (680m)</td></tr>
					</tbody></table></div>
				</section>
				<section aria-labelledby="park_tit">
					<h2 class="sm_tit" id="park_tit">주차</h2>
					<ul class="list_st_dot">
						<li><strong>학습관 주차장 46면 (2층 공사 중, 12.18까지 1층 22면만)</strong>30분 500원, 수강생 · 대관자는 안내데스크 확인 뒤 3시간 무료</li>
						<li><strong>가람공원 공영주차장 120면</strong>걸어서 4분, 1시간 1,000원</li>
						<li><strong>장애인 주차</strong>1층 출입구 앞 4면</li>
					</ul>
				</section>
			</div>'''

# ---------------------------------------------------------------- 강좌
B['regularList'] = search_box('강좌 이름 · 강사 이름으로 찾기', [('tit', '강좌 이름'), ('teacher', '강사')]) + '\n' + bbs_top('''
				<label for="state_sel" class="sr_only">접수 상태</label>
				<select id="state_sel" class="form_select"><option value="">접수 상태 전체</option><option value="open">지금 신청할 수 있는 강좌</option><option value="end">마감된 강좌</option></select>''') + '\n' + LIST_CARD
B['onedayList'] = search_box('특강 이름으로 찾기') + '\n' + bbs_top() + '\n' + LIST_CARD
B['onlineList'] = search_box('강좌 이름으로 찾기') + '\n' + bbs_top() + '\n' + LIST_CARD
B['regularDetail'] = view_box()
B['regularForm'] = steps(['강좌 확인 · 동의', '신청자 정보', '확인']) + f'''
			<form id="apply_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">강좌 확인 · 동의</h2>
				<div class="dl_tb_group" id="course_sum"></div>
				<div class="sub_sec">
{agree_wrap(agree_block('agree_priv', '개인정보 수집 · 이용 동의', PRIV), agree_block('agree_refund', '환불 기준 확인', '개강 전 취소: 전액 / 1/3 지나기 전: 2/3 / 1/2 지나기 전: 1/2 / 그 뒤: 환불 없음. 재료비는 첫날 재료를 받은 뒤에는 돌려 드리지 않습니다.'), agree_block('agree_sms', '강좌 소식 문자 받기', '새 학기 강좌 안내와 마감 임박 알림을 문자로 보냅니다. 언제든 마이페이지에서 끌 수 있습니다.', False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="#" class="btn btn-line-dark" id="back_detail">강좌로 돌아가기</a></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음{ARROW}</button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
{row(dl_row('<label for="ap_name">이름</label>', '<input type="text" id="ap_name" name="name" class="form_control input300" readonly required>', small='회원 정보에서 가져옴'))}
{row(dl_row('<label for="ap_phone">휴대전화</label>', '<input type="tel" id="ap_phone" name="phone" class="form_control input300" required data-check="phone" autocomplete="tel" placeholder="010-0000-0000"><p class="form_exp">일정이 바뀌면 이 번호로 문자를 보냅니다.</p>', twin=True), dl_row('<label for="ap_email">이메일</label>', '<input type="email" id="ap_email" name="email" class="form_control" data-check="email" autocomplete="email">', need=False, twin=True))}
{row(dl_row('수강료 감면', '<fieldset><legend class="sr_only">수강료 감면</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="dc_0" name="discount" value="" checked><label for="dc_0">해당 없음</label></span><span class="designRadio"><input type="radio" id="dc_1" name="discount" value="65세 이상 (30%)"><label for="dc_1">만 65세 이상 (30%)</label></span><span class="designRadio"><input type="radio" id="dc_2" name="discount" value="기초생활수급자 · 차상위 (전액)"><label for="dc_2">기초생활수급자 · 차상위 (전액)</label></span><span class="designRadio"><input type="radio" id="dc_3" name="discount" value="장애인 · 국가유공자 (50%)"><label for="dc_3">장애인 · 국가유공자 (50%)</label></span></div><p class="form_exp">증빙 서류는 첫 수업 전까지 안내데스크에 내 주세요.</p></fieldset>', need=False))}
{row(dl_row('<label for="ap_memo">남길 말</label>', '<textarea id="ap_memo" name="memo" class="form_control" maxlength="300" placeholder="강사에게 미리 알릴 점이 있으면 적어 주세요. (300자 이내)"></textarea>', need=False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3">다음{ARROW}</button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">수강 신청하기</button></div></div>
			</section>
			</form>
''' + done_panel('수강 신청을 마쳤습니다', '수강료는 신청일부터 3일 안에 가상계좌로 내 주세요. 내지 않으면 자동으로 취소됩니다.', f'<a href="{link("myCourse")}" class="btn btn-primary">수강 내역 보기</a><a href="{link("regular")}" class="btn btn-line-dark">다른 강좌 보기</a>')

B['guide'] = f'''			<section class="sub_sec" aria-labelledby="flow_tit">
				<h2 class="sm_tit" id="flow_tit">신청 순서</h2>
				<ol class="flow_list">
					<li><strong>회원가입 · 로그인</strong><span>본인 이름으로 가입합니다.</span></li>
					<li><strong>강좌 고르기</strong><span>한 학기 정규 강좌는 세 개까지</span></li>
					<li><strong>수강 신청</strong><span>먼저 신청한 순서, 정원이 차면 대기 접수</span></li>
					<li><strong>수강료 납부</strong><span>신청일부터 3일 안에 가상계좌로</span></li>
					<li><strong>수강 확정</strong><span>문자 안내 뒤 첫 수업</span></li>
				</ol>
			</section>
			<section class="sub_sec" aria-labelledby="fee_tit">
				<h2 class="sm_tit" id="fee_tit">수강료 감면</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">수강료 감면 대상과 비율, 증빙 서류</caption><colgroup><col class="width30"><col class="width15"><col></colgroup>
					<thead><tr><th scope="col">대상</th><th scope="col">감면</th><th scope="col">증빙 서류 (첫 수업 전까지)</th></tr></thead>
					<tbody>
						<tr><th scope="row">기초생활수급자 · 차상위계층</th><td class="tac">전액</td><td>수급자 증명서 또는 차상위계층 확인서</td></tr>
						<tr><th scope="row">장애인 · 국가유공자</th><td class="tac">50%</td><td>장애인 등록증 또는 국가유공자증 (본인)</td></tr>
						<tr><th scope="row">만 65세 이상</th><td class="tac">30%</td><td>신분증 (안내데스크에서 확인만 합니다)</td></tr>
						<tr><th scope="row">다자녀 가정 (자녀 셋 이상)</th><td class="tac">30%</td><td>가족관계증명서</td></tr>
					</tbody></table></div>
				<p class="form_exp">감면은 한 가지만 받을 수 있고, 재료비는 감면하지 않습니다.</p>
			</section>
			<section class="sub_sec" aria-labelledby="refund_tit">
				<h2 class="sm_tit" id="refund_tit">취소 · 환불 기준</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">취소 시점별 환불 금액</caption><colgroup><col class="width50"><col></colgroup>
					<thead><tr><th scope="col">취소한 때</th><th scope="col">돌려 드리는 금액</th></tr></thead>
					<tbody>
						<tr><th scope="row">개강 전</th><td class="tac">수강료 전액</td></tr>
						<tr><th scope="row">전체 회차의 1/3이 지나기 전</th><td class="tac">수강료의 2/3</td></tr>
						<tr><th scope="row">전체 회차의 1/2이 지나기 전</th><td class="tac">수강료의 1/2</td></tr>
						<tr><th scope="row">1/2이 지난 뒤</th><td class="tac">돌려 드리지 않음</td></tr>
					</tbody></table></div>
				<div class="btn_wrap"><div class="btn_right"><a href="{link('regular')}" class="btn btn-primary">정규 강좌 보러 가기{ARROW}</a></div></div>
			</section>'''

# ---------------------------------------------------------------- 학습 공간
ROOMS = [('세미나실 1', '2층 · 24석', '12,000원', '빔프로젝터 · 화이트보드 · 노트북 연결선', '독서 모임 · 강의 · 회의'),
         ('세미나실 2', '2층 · 16석', '9,000원', '대형 모니터 · 화이트보드', '소모임 · 스터디'),
         ('공작실', '1층 · 12석', '15,000원', '작업대 6개 · 수공구 · 집진기', '목공 · 수선 모임 (전동 공구는 강사 동반)'),
         ('조리실습실', '1층 · 14석', '18,000원', '조리대 7개 · 오븐 2대 · 냉장고', '요리 · 제과 모임 (재료 직접 준비)'),
         ('디지털 학습실', '3층 · PC 20대', '20,000원', 'PC 20대 · 프린터 · 전자칠판', '컴퓨터 실습 · 디지털 교육'),
         ('소강당', '4층 · 120석', '40,000원', '무대 · 음향 · 무선 마이크 4개', '발표회 · 공연 · 강연')]
SPACE_PHOTO = ['space-seminar', 'space-meeting', 'space-workshop', 'space-kitchen', 'space-lab', 'space-hall']
B['space'] = '''			<ul class="info_list">
''' + '\n'.join(f'''				<li>
					<div class="info_photo"><img src="{IMG}{SPACE_PHOTO[i]}.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>{n}</strong><span>{s}</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>{f} / 1시간</dd></div><div><dt>갖춘 것</dt><dd>{g}</dd></div></dl><p>{u}</p></div>
					<a href="{link('rental')}" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — {n}</span>{ARROW}</a>
				</li>''' for i, (n, s, f, g, u) in enumerate(ROOMS)) + '''
			</ul>
			<section class="sub_sec" aria-labelledby="rule_tit">
				<h2 class="sm_tit" id="rule_tit">이용 수칙</h2>
				<div class="exp_wrap">
					<ul class="list_st_dot">
						<li>이용일 3일 전까지 신청하고, 승인 문자를 받은 뒤 이용합니다.</li>
						<li>세 명 이상 비영리 학습 모임만 빌릴 수 있습니다. 판매 · 홍보 · 종교 · 정치 행사는 빌려 드리지 않습니다.</li>
						<li>가람시민 · 등록 동아리는 대관료의 50%를 감면합니다.</li>
						<li>쓰고 난 뒤 책상 배치를 처음처럼 돌려놓고 안내데스크에 열쇠를 반납합니다.</li>
					</ul>
				</div>
			</section>'''

B['rentalForm'] = steps(['공간 · 날짜 · 시간', '신청자 정보', '확인']) + f'''
			<form id="rental_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">공간 · 날짜 · 시간 고르기</h2>
				<fieldset class="sub_sec"><legend class="semi_tit">공간</legend><div class="pick_group" id="pick_room"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">날짜 <small class="total">(오늘부터 3일 뒤 ~ 2주 안, 일요일 휴관)</small></legend><div class="pick_group" id="pick_date"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">시간</legend><div class="pick_group" id="pick_time"><p class="form_exp">공간과 날짜를 먼저 골라 주세요.</p></div></fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음{ARROW}</button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
{row(dl_row('<label for="rt_group">모임 이름</label>', '<input type="text" id="rt_group" name="group" class="form_control" required maxlength="30" placeholder="예) 열 쪽 읽기 모임">', twin=True), dl_row('<label for="rt_people">인원</label>', '<div class="input_group"><input type="number" id="rt_people" name="people" class="form_control input100" required min="3" max="120" inputmode="numeric"><span class="input_unit">명</span></div><p class="form_exp">3명 이상, 공간 정원 이내</p>', twin=True))}
{row(dl_row('<label for="rt_phone">연락처</label>', '<input type="tel" id="rt_phone" name="phone" class="form_control input300" required data-check="phone" placeholder="010-0000-0000">'))}
{row(dl_row('<label for="rt_purpose">이용 목적</label>', '<textarea id="rt_purpose" name="purpose" class="form_control" required minlength="10" maxlength="300" placeholder="무엇을 하는 모임인지 10자 이상 적어 주세요."></textarea>'))}
				</div>
				<div class="sub_sec">
{agree_wrap(agree_block('agree_priv', '개인정보 수집 · 이용 동의', PRIV), agree_block('agree_rule', '이용 수칙 확인', '비영리 학습 모임만 쓸 수 있으며, 수칙을 어기면 이후 3개월 동안 대관을 받지 않습니다.'))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3">다음{ARROW}</button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">대관 신청하기</button></div></div>
			</section>
			</form>
''' + done_panel('대관 신청을 받았습니다', '하루 안에 승인 문자를 보냅니다. 승인 전에는 마이페이지에서 바로 취소할 수 있습니다.', f'<a href="{link("myRental")}" class="btn btn-primary">대관 내역 보기</a><a href="{link("rentalStatus")}" class="btn btn-line-dark">대관 현황 보기</a>')

B['rentalStatus'] = f'''			<div class="bbs_top">
				<div class="cate_list" id="date_chips" role="group" aria-label="날짜 고르기"></div>
				<a href="{link('rental')}" class="btn btn-dark sm">대관 신청{ARROW}</a>
			</div>
			<ul class="space_legend">
				<li><span class="slot able">{ic('circle-check')}예약 가능</span></li>
				<li><span class="slot used">{ic('circle-minus')}대관 중</span></li>
				<li><span class="slot class">{ic('book-open')}정기 강좌</span></li>
			</ul>
			<div class="tb_wrap" tabindex="0" role="region" aria-label="공간별 시간대 현황 표, 옆으로 밀어 볼 수 있습니다">
				<table class="tb_normal min768">
					<caption class="sr_only" id="status_cap">공간별 시간대 이용 현황</caption>
					<colgroup><col class="width20"><col class="width20"><col class="width20"><col class="width20"><col class="width20"></colgroup>
					<thead><tr><th scope="col">공간</th><th scope="col">09:00 ~ 12:00</th><th scope="col">13:00 ~ 15:00</th><th scope="col">15:00 ~ 18:00</th><th scope="col">18:00 ~ 21:00</th></tr></thead>
					<tbody id="status_rows" aria-live="polite"></tbody>
				</table>
			</div>
			<p class="form_exp">현황은 10분마다 바뀝니다. 지금 보고 있는 화면은 시안용 가상 현황입니다.</p>'''

# ---------------------------------------------------------------- 동아리
B['clubList'] = search_box('동아리 이름으로 찾기') + '\n' + bbs_top('''
				<span class="designChk"><input type="checkbox" id="recruit_only"><label for="recruit_only">회원 모집 중인 동아리만</label></span>''') + '\n' + LIST_CARD
B['clubDetail'] = view_box()
B['clubForm'] = f'''			<div class="exp_wrap"><p class="exp_txt mark">회원 5명 이상, 한 달에 두 번 이상 모이는 학습 모임이면 등록할 수 있습니다.</p><p class="exp_txt">등록하면 동아리방 예약 · 활동비 지원(한 해 최대 80만 원) · 발표회 참가를 할 수 있습니다.</p></div>
			<form id="club_form" class="sub_sec" novalidate>
				<div class="dl_tb_group" id="form_area">
{row(dl_row('<label for="cl_name">동아리 이름</label>', '<input type="text" id="cl_name" name="cname" class="form_control" required maxlength="20">', twin=True), dl_row('<label for="cl_cate">분야</label>', '<select id="cl_cate" name="cate" class="form_select" required><option value="">고르기</option><option>인문</option><option>예술</option><option>생활</option><option>봉사</option></select>', twin=True))}
{row(dl_row('<label for="cl_leader">대표자</label>', '<input type="text" id="cl_leader" name="leader" class="form_control" required>', twin=True), dl_row('<label for="cl_phone">대표자 연락처</label>', '<input type="tel" id="cl_phone" name="phone" class="form_control" required data-check="phone" placeholder="010-0000-0000">', twin=True))}
{row(dl_row('<label for="cl_members">회원 수</label>', '<div class="input_group"><input type="number" id="cl_members" name="members" class="form_control input100" required min="5" max="60" data-label="회원 수"><span class="input_unit">명</span></div><p class="form_exp">5명 이상</p>', twin=True), dl_row('<label for="cl_meet">모임 때</label>', '<input type="text" id="cl_meet" name="meet" class="form_control" required placeholder="예) 격주 토 10:00">', twin=True))}
{row(dl_row('<label for="cl_plan">활동 계획</label>', '<textarea id="cl_plan" name="plan" class="form_control" required minlength="30" maxlength="1000" placeholder="한 해 동안 무엇을 배우고 어떻게 나눌지 30자 이상 적어 주세요."></textarea>'))}
{row(dl_row('<label for="cl_file">회원 명단</label>', '<div class="designFile"><input type="file" id="cl_file" name="file" required accept=".hwp,.hwpx,.xlsx,.pdf" data-max-mb="10" data-label="회원 명단"><label for="cl_file">' + ic('paperclip') + '파일 고르기</label><span class="file_name">선택한 파일 없음</span></div><p class="form_exp">HWP · XLSX · PDF, 10MB 이하. 이름 · 연락처 뒤 네 자리만 적어 주세요.</p>'))}
				</div>
				<div class="sub_sec">
{agree_wrap(agree_block('agree_priv', '개인정보 수집 · 이용 동의', PRIV))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="{link('club')}" class="btn btn-line-dark">목록</a></div><div class="btn_right"><button type="submit" class="btn btn-primary">등록 신청</button></div></div>
			</form>
			<section id="step_done" class="step_panel" hidden aria-labelledby="done_tit">
				<div class="done_box">{ic('circle-check')}<h2 id="done_tit" class="step_tit">등록 신청을 받았습니다</h2><p>평생학습팀이 일주일 안에 대표자에게 연락드립니다.</p><dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
				<div class="btn_wrap"><div class="btn_right"><a href="{link('club')}" class="btn btn-primary">동아리 찾기</a></div></div></div>
			</section>'''
B['clubNewsList'] = search_box('소식 제목으로 찾기', chips=False) + '\n' + bbs_top() + '\n' + LIST_UL
B['clubNewsDetail'] = view_box()

# ---------------------------------------------------------------- 알림 마당
B['noticeList'] = search_box('제목으로 찾기', [('tit', '제목'), ('body', '내용')]) + '\n' + bbs_top() + '\n' + board_table('공지사항 목록: 번호, 분류, 제목, 작성, 등록일, 조회')
B['noticeDetail'] = view_box()
B['archiveList'] = search_box('자료 이름으로 찾기') + '\n' + bbs_top() + '\n' + LIST_UL
B['archiveDetail'] = view_box()
B['faq'] = search_box('궁금한 말로 찾기 (예: 환불)') + '\n' + bbs_top() + f'''
			<ul class="faq_list" id="list" aria-live="polite"></ul>
			<div class="exp_wrap sub_sec"><p class="exp_txt">찾는 답이 없으면 묻고 답하기에 남겨 주세요. 평일 이틀 안에 답합니다.</p></div>
			<div class="btn_wrap"><div class="btn_right"><a href="{link('qna')}" class="btn btn-dark">묻고 답하기{ARROW}</a></div></div>'''
B['qnaList'] = search_box('제목으로 찾기') + '\n' + bbs_top(f'''
				<a href="{BASE}community/qna/qnaForm.jsp" class="btn btn-primary sm" id="write_btn">{ic('pencil-line')}질문 남기기</a>''') + '\n' + board_table('묻고 답하기 목록: 번호, 분류, 제목, 작성자, 등록일, 답변', ('번호', '분류', '제목', '작성자', '등록일', '답변'))
B['qnaDetail'] = view_box()
B['qnaForm'] = f'''			<form id="qna_form" novalidate>
				<div class="dl_tb_group">
{row(dl_row('<label for="qa_cate">분류</label>', '<select id="qa_cate" name="cate" class="form_select" required><option value="">고르기</option><option>수강</option><option>대관</option><option>동아리</option><option>기타</option></select>', twin=True), dl_row('공개 여부', '<fieldset><legend class="sr_only">공개 여부</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="qs_0" name="secret" value="n" checked><label for="qs_0">공개</label></span><span class="designRadio"><input type="radio" id="qs_1" name="secret" value="y"><label for="qs_1">비공개</label></span></div></fieldset>', twin=True))}
{row(dl_row('<label for="qa_tit">제목</label>', '<input type="text" id="qa_tit" name="tit" class="form_control" required maxlength="60">'))}
{row(dl_row('<label for="qa_body">내용</label>', '<textarea id="qa_body" name="body" class="form_control" required minlength="10" maxlength="2000" placeholder="10자 이상 적어 주세요. 주민등록번호 · 계좌번호는 적지 마세요."></textarea><p class="form_exp"><span id="qa_len">0</span> / 2,000자</p>'))}
{row(dl_row('<label for="qa_file">첨부</label>', '<div class="designFile"><input type="file" id="qa_file" name="file" accept=".jpg,.jpeg,.png,.pdf,.hwp" data-max-mb="10"><label for="qa_file">' + ic('paperclip') + '파일 고르기</label><span class="file_name">선택한 파일 없음</span></div><p class="form_exp">JPG · PNG · PDF · HWP, 10MB 이하 1개</p>', need=False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="{link('qna')}" class="btn btn-line-dark">목록</a></div><div class="btn_right"><button type="submit" class="btn btn-primary">등록</button></div></div>
			</form>'''

# ---------------------------------------------------------------- 마이페이지
MY_SUM = '''			<section class="my_summary" aria-labelledby="my_name">
				<div class="my_user"><strong id="my_name">회원</strong><span id="my_meta"></span></div>
				<dl class="my_count"><div><dt>신청한 강좌</dt><dd id="cnt_course">0</dd></div><div><dt>대관 신청</dt><dd id="cnt_rental">0</dd></div></dl>
			</section>'''
MY_CHIPS = '''			<div class="bbs_top">
				<div class="cate_list" id="cate_list" role="group" aria-label="상태 고르기"></div>
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>'''
B['myCourse'] = MY_SUM + '\n' + MY_CHIPS + '\n' + LIST_UL
B['myRental'] = MY_SUM + '\n' + MY_CHIPS + '\n' + LIST_UL
B['myInfo'] = f'''			<section class="step_panel" id="step_1" aria-labelledby="pw_tit">
				<div class="member_box">
					<div class="member_head"><h2 id="pw_tit" class="step_tit">비밀번호 다시 확인</h2><p>회원 정보를 지키려고 비밀번호를 한 번 더 확인합니다.</p></div>
					<form id="pw_form" class="member_form" novalidate>
						<div class="form_group"><label for="re_pw" class="form_label">비밀번호</label><div class="pw_field"><input type="password" id="re_pw" class="form_control" required minlength="8" autocomplete="current-password"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false">{ic('eye')}</button></div><p class="caps_msg" hidden>{ic('circle-alert')}Caps Lock이 켜져 있습니다.</p></div>
						<button type="submit" class="btn btn-primary btn_submit">확인</button>
						<p class="demo_note">시안에서는 8자 이상이면 통과합니다.</p>
					</form>
				</div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="info_tit">
				<h2 id="info_tit" class="step_tit">회원 정보</h2>
				<form id="info_form" novalidate>
					<div class="dl_tb_group">
{row(dl_row('아이디', '<span id="mi_id"></span>', need=False, twin=True), dl_row('가입일', '<span id="mi_join"></span>', need=False, twin=True))}
{row(dl_row('<label for="mi_name">이름</label>', '<input type="text" id="mi_name" class="form_control input300" readonly>', need=False, small='바꾸려면 안내데스크로'))}
{row(dl_row('<label for="mi_phone">휴대전화</label>', '<input type="tel" id="mi_phone" name="phone" class="form_control input300" required data-check="phone">', twin=True), dl_row('<label for="mi_email">이메일</label>', '<input type="email" id="mi_email" name="email" class="form_control" required data-check="email">', twin=True))}
{row(dl_row('알림 받기', '<span class="designChk"><input type="checkbox" id="mi_sms" checked><label for="mi_sms">문자</label></span><span class="designChk"><input type="checkbox" id="mi_mail"><label for="mi_mail">이메일</label></span>', need=False))}
					</div>
					<div class="btn_wrap"><div class="btn_right"><button type="submit" class="btn btn-primary">저장</button></div></div>
				</form>
				<section class="leave_box" aria-labelledby="leave_tit">
					<div><strong id="leave_tit">회원 탈퇴</strong><p>탈퇴하면 수강 · 대관 내역과 수강 증명서를 다시 볼 수 없습니다. 진행 중인 강좌가 있으면 먼저 취소해 주세요.</p></div>
					<button type="button" class="btn btn-danger" id="leave_btn">탈퇴하기</button>
				</section>
			</section>'''

# ---------------------------------------------------------------- 회원
B['login'] = f'''			<div class="member_box">
				<div class="member_head"><h2>로그인</h2><p>수강 신청 · 대관 신청 · 마이페이지는 로그인한 뒤 쓸 수 있습니다.</p></div>
				<form id="login_form" class="member_form" novalidate>
					<div class="form_group"><label for="lg_id" class="form_label">아이디</label><input type="text" id="lg_id" name="id" class="form_control" required minlength="5" autocomplete="username"></div>
					<div class="form_group"><label for="lg_pw" class="form_label">비밀번호</label><div class="pw_field"><input type="password" id="lg_pw" name="pw" class="form_control" required minlength="8" autocomplete="current-password"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false">{ic('eye')}</button></div><p class="caps_msg" hidden>{ic('circle-alert')}Caps Lock이 켜져 있습니다.</p></div>
					<div class="member_opt"><span class="designChk"><input type="checkbox" id="lg_save"><label for="lg_save">아이디 저장</label></span><span class="member_links"><a href="{link('find')}">아이디 찾기</a><a href="{link('find')}?tab=pw">비밀번호 찾기</a></span></div>
					<button type="submit" class="btn btn-primary lg btn_submit">로그인</button>
					<p class="demo_note">시안에서는 5자 이상 아이디와 8자 이상 비밀번호면 가상 회원 「김가람」으로 들어갑니다.</p>
				</form>
				<div class="member_join"><p>아직 회원이 아니면 1분이면 가입할 수 있습니다.</p><a href="{link('join')}" class="btn btn-line-dark sm">회원가입{ARROW}</a></div>
			</div>'''
B['join'] = f'''			<div class="member_box wide">
''' + steps(['약관 동의', '정보 입력', '가입 완료']) + f'''
				<form id="join_form" novalidate>
				<section class="step_panel" id="step_1" aria-labelledby="j1_tit">
					<h2 id="j1_tit" class="step_tit">약관 동의</h2>
{agree_wrap(agree_block('agree_terms', '이용약관 동의', '제1조(목적) 이 약관은 가람시 평생학습관 누리집 이용 조건과 절차를 정합니다. 제2조(회원) 회원은 본인 정보로 가입해야 하며, 다른 사람 정보로 가입하면 이용을 멈출 수 있습니다.'), agree_block('agree_priv', '개인정보 수집 · 이용 동의', '수집 항목: 아이디 · 비밀번호 · 이름 · 생년월일 · 휴대전화 · 이메일<br>수집 목적: 회원 관리, 수강 · 대관 신청 확인<br>보유 기간: 탈퇴할 때까지'), agree_block('agree_ad', '강좌 소식 받기', '새 학기 강좌 안내를 문자 · 이메일로 보냅니다.', False))}
					<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음{ARROW}</button></div></div>
				</section>
				<section class="step_panel" id="step_2" hidden aria-labelledby="j2_tit">
					<h2 id="j2_tit" class="step_tit">정보 입력</h2>
					<div class="dl_tb_group">
{row(dl_row('<label for="jn_id">아이디</label>', '<div class="input_group"><input type="text" id="jn_id" name="id" class="form_control" required data-check="id" data-need="id_chk" autocomplete="username"><button type="button" class="btn btn-line-dark" id="id_chk" data-need-msg="아이디 중복 확인을 해 주세요.">중복 확인</button></div><p class="form_exp">영문 소문자로 시작, 5~12자</p><p class="form_ok" id="id_ok" hidden>' + ic('circle-check') + '쓸 수 있는 아이디입니다.</p>'))}
{row(dl_row('<label for="jn_pw">비밀번호</label>', '<div class="pw_field"><input type="password" id="jn_pw" name="pw" class="form_control" required data-check="pw" autocomplete="new-password" aria-describedby="pw_level"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false">' + ic('eye') + '</button></div><p class="caps_msg" hidden>' + ic('circle-alert') + 'Caps Lock이 켜져 있습니다.</p><div class="pw_meter" id="pw_meter" aria-hidden="true"><span></span><span></span><span></span><span></span></div><p class="pw_level" id="pw_level" aria-live="polite">영문 · 숫자 · 특수문자를 섞어 8~16자</p>', twin=True), dl_row('<label for="jn_pw2">비밀번호 확인</label>', '<input type="password" id="jn_pw2" name="pw2" class="form_control" required data-check="same:#jn_pw" autocomplete="new-password">', twin=True))}
{row(dl_row('<label for="jn_name">이름</label>', '<input type="text" id="jn_name" name="name" class="form_control" required autocomplete="name">', twin=True), dl_row('<label for="jn_birth">생년월일</label>', '<input type="text" id="jn_birth" name="birth" class="form_control" required data-check="birth" inputmode="numeric" maxlength="10" placeholder="예) 1975-03-08">', twin=True))}
{row(dl_row('<label for="jn_phone">휴대전화</label>', '<input type="tel" id="jn_phone" name="phone" class="form_control" required data-check="phone" autocomplete="tel" placeholder="010-0000-0000">', twin=True), dl_row('<label for="jn_email">이메일</label>', '<input type="email" id="jn_email" name="email" class="form_control" required data-check="email" autocomplete="email">', twin=True))}
					</div>
					<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary">가입하기</button></div></div>
				</section>
				</form>
				<section class="step_panel" id="step_3" hidden aria-labelledby="j3_tit">
					<div class="done_box">{ic('circle-check')}<h2 id="j3_tit" class="step_tit">가입을 마쳤습니다</h2><p><strong id="join_name"></strong>님, 이제 수강 · 대관을 신청할 수 있습니다.</p>
					<div class="btn_wrap"><div class="btn_right"><a href="{link('regular')}" class="btn btn-primary">강좌 둘러보기</a><a href="{link('login')}" class="btn btn-line-dark">로그인</a></div></div></div>
				</section>
			</div>'''
B['find'] = f'''			<div class="member_box">
				<div class="find_tab" role="tablist" aria-label="찾을 것 고르기" id="find_tab">
					<button type="button" role="tab" id="ft_id" aria-controls="fp_id" aria-selected="true" data-tab="id">아이디 찾기</button>
					<button type="button" role="tab" id="ft_pw" aria-controls="fp_pw" aria-selected="false" tabindex="-1" data-tab="pw">비밀번호 찾기</button>
				</div>
				<div role="tabpanel" id="fp_id" aria-labelledby="ft_id">
					<form id="find_id_form" class="member_form" novalidate>
						<div class="form_group"><label for="fi_name" class="form_label">이름</label><input type="text" id="fi_name" class="form_control" required></div>
						<div class="form_group"><label for="fi_phone" class="form_label">휴대전화</label><input type="tel" id="fi_phone" class="form_control" required data-check="phone" placeholder="010-0000-0000"></div>
						<button type="submit" class="btn btn-primary btn_submit">아이디 찾기</button>
					</form>
					<div class="find_result" id="id_result" hidden aria-live="polite"><p>가입한 아이디</p><strong>lear*****01</strong><p>2024.03.02 가입</p><a href="{link('login')}" class="btn btn-primary sm">로그인</a></div>
				</div>
				<div role="tabpanel" id="fp_pw" aria-labelledby="ft_pw" hidden>
					<form id="find_pw_form" class="member_form" novalidate>
						<div class="form_group"><label for="fp_uid" class="form_label">아이디</label><input type="text" id="fp_uid" class="form_control" required></div>
						<div class="form_group"><label for="fp_phone" class="form_label">휴대전화</label><input type="tel" id="fp_phone" class="form_control" required data-check="phone" placeholder="010-0000-0000"></div>
						<button type="submit" class="btn btn-primary btn_submit">임시 비밀번호 받기</button>
					</form>
					<div class="find_result" id="pw_result" hidden aria-live="polite"><p>입력한 번호로 임시 비밀번호를 보냈습니다.</p><strong>010-****-7730</strong><p>로그인한 뒤 바로 바꿔 주세요.</p><a href="{link('login')}" class="btn btn-primary sm">로그인</a></div>
				</div>
			</div>'''

# ---------------------------------------------------------------- 도움
B['search'] = '''			<form class="search_box" id="search_form" role="search">
				<div class="inner_search">
					<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="강좌 · 공지 · 자료 · 질문을 한 번에 찾기">
					<button type="submit" class="btn btn-dark">''' + ic('search') + '''검색</button>
				</div>
				<div class="cate_list" id="popular" aria-label="많이 찾는 말"></div>
			</form>
			<p class="total" id="search_sum" aria-live="polite"></p>
			<div id="search_result"></div>'''

B['sitemap'] = '''			<div class="sitemap_list">
''' + '\n'.join(f'''				<section aria-labelledby="sm_{gk}">
					<h2 id="sm_{gk}">{gname}</h2>
					<ul>
''' + '\n'.join(f'\t\t\t\t\t\t<li><a href="{href(p)}">{n}{ARROW}</a></li>' for k, n, p in subs) + '''
					</ul>
				</section>''' for gk, gname, gexp, subs in MENU + EXTRA) + '''
			</div>'''


def terms_body(arts, date):
    toc = ''.join(f'<a href="#art_{i}">{t}</a>' for i, (t, _) in enumerate(arts, 1))
    secs = '\n'.join(f'\t\t\t\t\t<section id="art_{i}" aria-labelledby="art_t{i}"><h2 id="art_t{i}">{t}</h2>{c}</section>' for i, (t, c) in enumerate(arts, 1))
    return f'''			<div class="terms_con">
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong>{toc}</nav>
				<div class="terms_body">
{secs}
					<p class="terms_date">시행일: {date}</p>
				</div>
			</div>'''


B['policy'] = terms_body([
    ('제1조 처리하는 개인정보 항목', '<p>학습관은 아래 항목을 처리합니다.</p><ol class="list_st_dot"><li>회원가입: 아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일</li><li>수강 신청: 감면 대상 여부, 남길 말</li><li>대관 신청: 모임 이름, 인원, 연락처, 이용 목적</li></ol>'),
    ('제2조 처리 목적', '<p>회원 관리, 수강 · 대관 신청 확인과 안내 문자 발송, 수강 증명서 발급, 통계(개인을 알아볼 수 없게 바꾼 것)에만 씁니다.</p>'),
    ('제3조 보유 기간', '<ol class="list_st_dot"><li>회원 정보: 탈퇴할 때까지</li><li>수강 기록: 수강이 끝나고 3년 (수강 증명서 발급)</li><li>대관 기록: 이용일부터 1년</li></ol>'),
    ('제4조 제3자 제공', '<p>법령에 정한 경우가 아니면 다른 기관에 주지 않습니다.</p>'),
    ('제5조 정보주체의 권리', '<p>언제든 마이페이지에서 정보를 보고 고치거나 탈퇴할 수 있습니다. 처리 정지를 원하면 개인정보 보호 담당자에게 알려 주세요.</p>'),
    ('제6조 개인정보 보호 담당', '<p>운영지원팀 정○○ · 031-555-2740 · privacy@garam.example (가상)</p>'),
], '2026년 3월 1일')
B['terms'] = terms_body([
    ('제1조 목적', '<p>이 약관은 가람시 평생학습관 누리집(이하 "누리집") 이용 조건과 절차를 정합니다.</p>'),
    ('제2조 회원가입', '<p>본인 정보로 가입해야 합니다. 만 14세 미만은 보호자가 가입하고 자녀 정보를 넣어 신청합니다.</p>'),
    ('제3조 수강 신청', '<ol class="list_st_dot"><li>정규 강좌는 한 학기에 세 개까지 신청할 수 있습니다.</li><li>신청일부터 3일 안에 수강료를 내지 않으면 취소됩니다.</li></ol>'),
    ('제4조 대관', '<p>비영리 학습 모임만 빌릴 수 있으며, 수칙을 어기면 3개월 동안 대관을 받지 않습니다.</p>'),
    ('제5조 게시물', '<p>다른 사람을 헐뜯거나 광고하는 글은 알리지 않고 지울 수 있습니다.</p>'),
    ('제6조 이용 제한', '<p>다른 사람 정보로 가입하거나 신청한 경우 이용을 멈출 수 있습니다.</p>'),
], '2026년 3월 1일')

# ---------------------------------------------------------------- 화면 목록
P = [
    # (경로, 키, 제목, 설명, 본문키, css, js, narrow)
    ('about/greeting/greeting', 'greeting', '인사말', '가람시 평생학습관이 무엇을 하려는 곳인지 말씀드립니다.', 'greeting', ('sub', 'board'), False, True),
    ('about/history/history', 'history', '연혁', '2008년 조례 제정부터 지금까지의 걸음입니다.', 'history', ('sub', 'board'), True, True),
    ('about/facility/facility', 'facility', '시설 안내', '층마다 어떤 공간이 있는지 도면과 표로 봅니다.', 'facility', ('sub', 'board'), True, False),
    ('about/location/location', 'location', '오시는 길', '버스 · 지하철 · 자가용으로 오는 길입니다.', 'location', ('sub', 'board'), False, False),
    ('course/regular/regularList', 'regular', '정규 강좌', '한 학기(10주 안팎) 동안 이어지는 강좌를 찾아 신청합니다.', 'regularList', ('sub', 'board'), True, False),
    ('course/regular/regularDetail', 'regular', '강좌 상세', '강좌 시간 · 장소 · 수업 계획을 확인합니다.', 'regularDetail', ('sub', 'board'), True, False),
    ('course/regular/regularForm', 'regular', '수강 신청', '세 단계로 신청하고 신청번호를 받습니다.', 'regularForm', ('sub', 'board'), True, True),
    ('course/oneday/onedayList', 'oneday', '원데이 특강', '하루 한 번으로 끝나는 강좌입니다. 날짜가 가까운 순서로 보여 드립니다.', 'onedayList', ('sub', 'board'), True, False),
    ('course/online/onlineList', 'online', '온라인 강좌', '신청 없이 언제든 영상으로 듣는 강좌입니다.', 'onlineList', ('sub', 'board'), True, False),
    ('course/guide/guide', 'guide', '수강 신청 안내', '신청 순서와 수강료 감면, 취소 · 환불 기준입니다.', 'guide', ('sub', 'board'), False, False),
    ('space/space/space', 'space', '공간 안내', '빌릴 수 있는 공간 여섯 곳과 대관료입니다.', 'space', ('sub', 'board'), False, False),
    ('space/rental/rentalForm', 'rental', '대관 신청', '공간 · 날짜 · 시간을 골라 대관을 신청합니다.', 'rentalForm', ('sub', 'board'), True, True),
    ('space/status/rentalStatus', 'rentalStatus', '대관 현황', '날짜별로 비어 있는 시간을 확인합니다.', 'rentalStatus', ('sub', 'board'), True, False),
    ('club/club/clubList', 'club', '동아리 찾기', '학습관에 등록된 동아리와 모집 여부를 봅니다.', 'clubList', ('sub', 'board'), True, False),
    ('club/club/clubDetail', 'club', '동아리 소개', '모임 때와 곳, 가입 방법을 확인합니다.', 'clubDetail', ('sub', 'board'), True, False),
    ('club/register/clubForm', 'clubForm', '동아리 등록', '회원 5명 이상 학습 모임을 동아리로 등록합니다.', 'clubForm', ('sub', 'board'), True, True),
    ('club/news/clubNewsList', 'clubNews', '활동 소식', '동아리들이 올린 활동 소식입니다.', 'clubNewsList', ('sub', 'board'), True, False),
    ('club/news/clubNewsDetail', 'clubNews', '활동 소식 보기', '동아리 활동 소식을 읽습니다.', 'clubNewsDetail', ('sub', 'board'), True, False),
    ('community/notice/noticeList', 'notice', '공지사항', '수강 · 시설 · 동아리 · 행사 소식을 알립니다.', 'noticeList', ('sub', 'board'), True, False),
    ('community/notice/noticeDetail', 'notice', '공지 보기', '공지 내용과 첨부 파일을 확인합니다.', 'noticeDetail', ('sub', 'board'), True, False),
    ('community/archive/archiveList', 'archive', '학습 자료실', '강좌 안내 책자 · 서식 · 교재를 내려받습니다.', 'archiveList', ('sub', 'board'), True, False),
    ('community/archive/archiveDetail', 'archive', '자료 보기', '자료 설명과 파일을 확인합니다.', 'archiveDetail', ('sub', 'board'), True, False),
    ('community/faq/faq', 'faq', '자주 묻는 질문', '수강 · 환불 · 대관 · 회원에 대해 자주 받는 질문입니다.', 'faq', ('sub', 'board'), True, False),
    ('community/qna/qnaList', 'qna', '묻고 답하기', '궁금한 점을 남기면 평일 이틀 안에 답합니다.', 'qnaList', ('sub', 'board'), True, False),
    ('community/qna/qnaDetail', 'qna', '질문 보기', '질문과 답변을 확인합니다.', 'qnaDetail', ('sub', 'board'), True, False),
    ('community/qna/qnaForm', 'qna', '질문 남기기', '분류와 제목, 내용을 적어 질문을 남깁니다.', 'qnaForm', ('sub', 'board'), True, True),
    ('mypage/course/myCourse', 'myCourse', '수강 내역', '신청한 강좌와 지난 강좌를 확인하고 취소합니다.', 'myCourse', ('sub', 'board'), True, False),
    ('mypage/rental/myRental', 'myRental', '대관 내역', '신청한 대관을 확인하고 취소합니다.', 'myRental', ('sub', 'board'), True, False),
    ('mypage/info/myInfo', 'myInfo', '회원정보 수정', '연락처와 알림 받기를 바꾸고, 탈퇴할 수 있습니다.', 'myInfo', ('sub', 'board', 'member'), True, True),
    ('member/login/login', 'login', '로그인', '아이디와 비밀번호로 로그인합니다.', 'login', ('sub', 'board', 'member'), True, False),
    ('member/join/join', 'join', '회원가입', '약관 동의 · 정보 입력 두 단계로 가입합니다.', 'join', ('sub', 'board', 'member'), True, False),
    ('member/find/find', 'find', '아이디 · 비밀번호 찾기', '가입할 때 쓴 휴대전화 번호로 찾습니다.', 'find', ('sub', 'board', 'member'), True, False),
    ('help/search/search', 'search', '통합검색', '강좌 · 공지 · 자료 · 자주 묻는 질문을 한 번에 찾습니다.', 'search', ('sub', 'board'), True, False),
    ('help/sitemap/sitemap', 'sitemap', '사이트맵', '누리집의 모든 화면입니다.', 'sitemap', ('sub', 'board'), False, False),
    ('help/policy/policy', 'policy', '개인정보처리방침', '학습관이 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다.', 'policy', ('sub', 'board'), False, False),
    ('help/terms/terms', 'terms', '이용약관', '누리집 이용 조건과 절차입니다.', 'terms', ('sub', 'board'), False, False),
]


def write(rel, text):
    path = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(text)


def main():
    write('jsp/sian_2/include/header.jsp', build_header())
    write('jsp/sian_2/include/confirm.jsp', CONFIRM)
    for path, key, title, exp, bkey, css, js, narrow in P:
        write(f'jsp/sian_2/{path}.jsp', page(path, key, title, exp, B[bkey], css, js, narrow))
    print(f'{len(P)} pages')


if __name__ == '__main__':
    main()
