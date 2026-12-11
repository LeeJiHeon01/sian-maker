# 시안 3 서브 화면 생성 (다온시 소상공인 · 상권지원센터) : 메뉴 표 → 헤더(메가 메뉴) · 확인 창 · 서브 틀(A형: 줄무늬 바탕 가운데 큰 제목 + 글자 탭) + 화면별 본문. 틀을 고칠 때는 이 파일을 고쳐 다시 실행한다.
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CTX = '${pageContext.request.contextPath}'
BASE = CTX + '/jsp/sian_3/'
IMG = CTX + '/img/sian_3/'
ARROW = '<i class="icon-arrow-right" aria-hidden="true"></i>'
ORG = '다온시 소상공인 · 상권지원센터'


def ic(n):
    return f'<i class="icon-{n}" aria-hidden="true"></i>'


def arw():
    return '<span class="btn_arw">' + ic('arrow-right') + '</span>'


MENU = [
    ('about', '센터 소개', '센터가 하는 일과 찾아오는 길을 안내합니다.', [
        ('greeting', '인사말', 'about/greeting/greeting'), ('work', '하는 일', 'about/work/work'), ('location', '오시는 길', 'about/location/location')]),
    ('support', '지원사업', '지원사업 공고와 정책자금, 내게 맞는 지원을 찾습니다.', [
        ('biz', '지원사업 공고', 'support/biz/bizList'), ('fund', '정책자금 안내', 'support/fund/fund'), ('finder', '맞춤 지원 찾기', 'support/finder/finder')]),
    ('market', '상권 정보', '골목 가게 지도와 상권 분석 자료를 봅니다.', [
        ('shopMap', '가게 찾기 지도', 'market/map/shopMap'), ('analysis', '상권 분석', 'market/analysis/analysis'), ('alley', '골목상권 소개', 'market/alley/alley')]),
    ('edu', '교육 · 컨설팅', '경영 교육과 1:1 컨설팅을 신청합니다.', [
        ('edu', '경영 교육', 'edu/edu/eduList'), ('consult', '1:1 컨설팅 예약', 'edu/consult/consultForm'), ('guide', '교육 신청 안내', 'edu/guide/guide')]),
    ('community', '알림 마당', '공지 · 자료 · 자주 묻는 질문 · 묻고 답하기.', [
        ('notice', '공지사항', 'community/notice/noticeList'), ('archive', '자료실', 'community/archive/archiveList'),
        ('faq', '자주 묻는 질문', 'community/faq/faq'), ('qna', '묻고 답하기', 'community/qna/qnaList')]),
    ('mypage', '마이페이지', '신청 · 상담 예약 내역과 회원 정보를 확인합니다.', [
        ('myApply', '신청 내역', 'mypage/apply/myApply'), ('myConsult', '상담 예약 내역', 'mypage/consult/myConsult'), ('myInfo', '회원정보 수정', 'mypage/info/myInfo')]),
]
EXTRA = [
    ('member', '회원', '', [('login', '로그인', 'member/login/login'), ('join', '회원가입', 'member/join/join'), ('find', '아이디 · 비밀번호 찾기', 'member/find/find')]),
    ('help', '이용 도움', '', [('search', '통합검색', 'help/search/search'), ('sitemap', '사이트맵', 'help/sitemap/sitemap'), ('policy', '개인정보처리방침', 'help/policy/policy'), ('terms', '이용약관', 'help/terms/terms')]),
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


def build_header():
    logo = f'<img src="{IMG}logo_mark.svg" alt="" width="40" height="40">'
    gnb = ''.join(f'<li><button type="button" class="gnb_btn" aria-expanded="false" aria-controls="mega_menu">{g[1]}</button></li>' for g in MENU)
    cols = ''.join(f'<div class="mega_col"><strong>{g[1]}</strong><ul>' + ''.join(f'<li><a href="{href(p)}" data-menu="{k}">{n}{ARROW}</a></li>' for k, n, p in g[3]) + '</ul></div>' for g in MENU)
    allm = ''.join(f'<section aria-labelledby="all_tit_{i}"><h2 id="all_tit_{i}"><span>0{i}</span>{g[1]}</h2><ul class="all_sub">' + ''.join(f'<li><a href="{href(p)}">{n}</a></li>' for k, n, p in g[3]) + '</ul></section>' for i, g in enumerate(MENU, 1))
    return f'''<%-- 시안 3 머리 : 본문 바로가기 · 양끝까지 한 줄 헤더(읽은 만큼 선) · 메가 메뉴 · 전체 화면 사이트맵 (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap" id="page_top">
	<div class="header_row">
		<a class="logo" href="{BASE}index.jsp">{logo}<span class="logo_txt"><strong>{ORG}</strong><span>가게와 골목을 같이 키웁니다</span></span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-mega><ul>{gnb}</ul></nav>
		<div class="util_menu">
			<ul class="top_menu"><li><a href="{link('login')}" data-login-link>로그인</a></li><li><a href="{link('join')}" data-join-link>회원가입</a></li></ul>
			<a href="{link('shopMap')}" class="find_btn" aria-label="가게 찾기 지도">{ic("map-pin")}<span>가게 찾기</span></a>
			<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체메뉴 열기" aria-expanded="false" aria-controls="all_menu">{ic("menu")}</button>
		</div>
	</div>
	<div class="mega_menu" id="mega_menu" hidden><div class="inner">{cols}</div></div>
	<span class="read_bar" aria-hidden="true"></span>
</header>
<div class="all_menu" id="all_menu" data-layer role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_top">
		<a class="logo" href="{BASE}index.jsp">{logo}<span class="logo_txt"><strong>{ORG}</strong></span></a>
		<button type="button" class="all_close_btn" data-all-menu-close>{ic("x")}닫기</button>
	</div>
	<nav class="all_menu_body" aria-label="전체 메뉴 목록"><div class="inner">{allm}</div></nav>
</div>
'''


CONFIRM = '''<%-- 시안 3 확인 창 : UI.confirm(문장, 버튼 글자, 위험) 이 쓴다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<div class="popup_dim" id="confirm_pop" data-layer role="alertdialog" aria-modal="true" aria-labelledby="confirm_tit" aria-describedby="confirm_msg" hidden>
	<div class="popup_box">
		<div class="popup_body">
			<h2 class="popup_tit" id="confirm_tit">확인해 주세요</h2>
			<p id="confirm_msg" data-confirm-msg></p>
		</div>
		<div class="btn_wrap">
			<button type="button" class="btn btn-line-dark" data-confirm-no><span>취소</span></button>
			<button type="button" class="btn btn-primary" data-confirm-ok>확인</button>
		</div>
	</div>
</div>
'''


def sub_top(sub_key, title, exp):
    gk = SUB[sub_key][0]
    g = GROUPS[gk]
    crumbs = f'<li><a href="{BASE}index.jsp">{ic("house")}<span class="sr_only">홈</span></a></li><li><a href="{href(g[3][0][2])}">{g[1]}</a></li>'
    crumbs += (f'<li><a href="{link(sub_key)}">{SUB[sub_key][1]}</a></li><li aria-current="page">{title}</li>' if title != SUB[sub_key][1] else f'<li aria-current="page">{title}</li>')
    tabs = ''.join(f'<li><a href="{href(p)}" data-menu="{k}">{n}</a></li>' for k, n, p in g[3])
    return f'''	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">{g[1]}</p>
			<h1 class="sub_tit">{title}</h1>
			<p class="sub_exp">{exp}</p>
			<nav class="location" aria-label="현재 위치"><ol>{crumbs}</ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="{g[1]} 하위 메뉴"><div class="inner"><ul>{tabs}</ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄">{ic('printer')}</button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사">{ic('link')}</button></div>
		</div></nav>
	</div>'''


def page(path, key, title, exp, body, css=('sub', 'board'), js=True, narrow=False):
    j = f'\n<script defer src="{CTX}/js/sian_3/{path}.js"></script>' if js else ''
    links = '\n'.join(f'<link rel="stylesheet" href="{CTX}/css/sian_3/{c}.css">' for c in css)
    return f'''<%-- 시안 3 {title} : {exp} (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>{title} | {ORG}</title>
{links}{j}
</head>
<body data-page="{key}" data-ctx="{CTX}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
{sub_top(key, title, exp)}
	<div class="sub_con">
		<div class="{'inner narrow' if narrow else 'inner'}">
{body}
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
'''


# ---------------------------------------------------------------- 자주 쓰는 본문 조각
def search_box(placeholder, opts=None, chips=True):
    sel = ''
    if opts:
        o = ''.join(f'<option value="{v}">{n}</option>' for v, n in opts)
        sel = f'<label for="search_field" class="sr_only">검색 범위</label><select id="search_field" class="form_select">{o}</select>'
    ch = '\n				<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>' if chips else ''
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


LIST_UL = '''			<ul class="bbs_type_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>'''


def board_table(caption, cols=('번호', '분류', '제목', '작성', '등록일', '조회')):
    widths = ['width10', 'width10', '', 'width15', 'width15', 'width10']
    cls = ['m_hide', 'pc_col', '', 'pc_col', '', 'm_hide']
    colg = '\n'.join(f'						<col class="{w}">' if w else '						<col>' for w in widths)
    th = '\n'.join(f'							<th scope="col"{(" class=" + chr(34) + c + chr(34)) if c else ""}>{n}</th>' for n, c in zip(cols, cls))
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


PRIV = '수집 항목: 이름 · 휴대전화 · 이메일<br>수집 목적: 신청 확인 · 일정 안내 문자 발송<br>보유 기간: 지원 · 교육이 끝나고 3년<br>동의하지 않을 수 있으며, 동의하지 않으면 신청할 수 없습니다.'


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
    return '					<div class="dl_tb_row">' + ''.join(dls) + '</div>'


def steps(names):
    li = ''.join(f'<li{" aria-current=" + chr(34) + "step" + chr(34) if i == 0 else ""}>{n}</li>' for i, n in enumerate(names))
    return f'			<ol class="step_list" aria-label="진행 단계">{li}</ol>'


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

# ---- 시안 1과 같은 본문 (사이트와 무관)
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
{row(dl_row('<label for="qa_cate">분류</label>', '<select id="qa_cate" name="cate" class="form_select" required><option value="">고르기</option><option>지원사업</option><option>자금</option><option>교육</option><option>기타</option></select>', twin=True), dl_row('공개 여부', '<fieldset><legend class="sr_only">공개 여부</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="qs_0" name="secret" value="n" checked><label for="qs_0">공개</label></span><span class="designRadio"><input type="radio" id="qs_1" name="secret" value="y"><label for="qs_1">비공개</label></span></div></fieldset>', twin=True))}
{row(dl_row('<label for="qa_tit">제목</label>', '<input type="text" id="qa_tit" name="tit" class="form_control" required maxlength="60">'))}
{row(dl_row('<label for="qa_body">내용</label>', '<textarea id="qa_body" name="body" class="form_control" required minlength="10" maxlength="2000" placeholder="10자 이상 적어 주세요. 주민등록번호 · 계좌번호는 적지 마세요."></textarea><p class="form_exp"><span id="qa_len">0</span> / 2,000자</p>'))}
{row(dl_row('<label for="qa_file">첨부</label>', '<div class="designFile"><input type="file" id="qa_file" name="file" accept=".jpg,.jpeg,.png,.pdf,.hwp" data-max-mb="10"><label for="qa_file">' + ic('paperclip') + '파일 고르기</label><span class="file_name">선택한 파일 없음</span></div><p class="form_exp">JPG · PNG · PDF · HWP, 10MB 이하 1개</p>', need=False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="{link('qna')}" class="btn btn-line-dark">목록</a></div><div class="btn_right"><button type="submit" class="btn btn-primary">등록</button></div></div>
			</form>'''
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
					<div><strong id="leave_tit">회원 탈퇴</strong><p>탈퇴하면 지원사업 · 교육 신청 내역과 상담 기록을 다시 볼 수 없습니다. 진행 중인 신청이 있으면 먼저 취소해 주세요.</p></div>
					<button type="button" class="btn btn-danger" id="leave_btn">탈퇴하기</button>
				</section>
			</section>'''
B['login'] = f'''			<div class="member_box">
				<div class="member_head"><h2>로그인</h2><p>지원사업 · 교육 신청, 상담 예약, 마이페이지는 로그인한 뒤 쓸 수 있습니다.</p></div>
				<form id="login_form" class="member_form" novalidate>
					<div class="form_group"><label for="lg_id" class="form_label">아이디</label><input type="text" id="lg_id" name="id" class="form_control" required minlength="5" autocomplete="username"></div>
					<div class="form_group"><label for="lg_pw" class="form_label">비밀번호</label><div class="pw_field"><input type="password" id="lg_pw" name="pw" class="form_control" required minlength="8" autocomplete="current-password"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false">{ic('eye')}</button></div><p class="caps_msg" hidden>{ic('circle-alert')}Caps Lock이 켜져 있습니다.</p></div>
					<div class="member_opt"><span class="designChk"><input type="checkbox" id="lg_save"><label for="lg_save">아이디 저장</label></span><span class="member_links"><a href="{link('find')}">아이디 찾기</a><a href="{link('find')}?tab=pw">비밀번호 찾기</a></span></div>
					<button type="submit" class="btn btn-primary lg btn_submit">로그인</button>
					<p class="demo_note">시안에서는 5자 이상 아이디와 8자 이상 비밀번호면 가상 회원 「한다온」으로 들어갑니다.</p>
				</form>
				<div class="member_join"><p>아직 회원이 아니면 1분이면 가입할 수 있습니다.</p><a href="{link('join')}" class="btn btn-line-dark sm">회원가입{ARROW}</a></div>
			</div>'''
B['join'] = f'''			<div class="member_box wide">
''' + steps(['약관 동의', '정보 입력', '가입 완료']) + f'''
				<form id="join_form" novalidate>
				<section class="step_panel" id="step_1" aria-labelledby="j1_tit">
					<h2 id="j1_tit" class="step_tit">약관 동의</h2>
{agree_wrap(agree_block('agree_terms', '이용약관 동의', '제1조(목적) 이 약관은 다온시 소상공인 · 상권지원센터 누리집 이용 조건과 절차를 정합니다. 제2조(회원) 회원은 본인 정보로 가입해야 하며, 다른 사람 정보로 가입하면 이용을 멈출 수 있습니다.'), agree_block('agree_priv', '개인정보 수집 · 이용 동의', '수집 항목: 아이디 · 비밀번호 · 이름 · 생년월일 · 휴대전화 · 이메일<br>수집 목적: 회원 관리, 수강 · 대관 신청 확인<br>보유 기간: 탈퇴할 때까지'), agree_block('agree_ad', '강좌 소식 받기', '새 학기 강좌 안내를 문자 · 이메일로 보냅니다.', False))}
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
					<div class="done_box">{ic('circle-check')}<h2 id="j3_tit" class="step_tit">가입을 마쳤습니다</h2><p><strong id="join_name"></strong>님, 이제 지원사업 · 교육을 신청할 수 있습니다.</p>
					<div class="btn_wrap"><div class="btn_right"><a href="{link('biz')}" class="btn btn-primary">지원사업 보기</a><a href="{link('login')}" class="btn btn-line-dark">로그인</a></div></div></div>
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
B['search'] = '''			<form class="search_box" id="search_form" role="search">
				<div class="inner_search">
					<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="지원사업 · 교육 · 공지 · 자료를 한 번에 찾기">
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
''' + '\n'.join(f'						<li><a href="{href(p)}">{n}{ARROW}</a></li>' for k, n, p in subs) + '''
					</ul>
				</section>''' for gk, gname, gexp, subs in MENU + EXTRA) + '''
			</div>'''

def terms_body(arts, date):
    toc = ''.join(f'<a href="#art_{i}">{t}</a>' for i, (t, _) in enumerate(arts, 1))
    secs = '\n'.join(f'					<section id="art_{i}" aria-labelledby="art_t{i}"><h2 id="art_t{i}">{t}</h2>{c}</section>' for i, (t, c) in enumerate(arts, 1))
    return f'''			<div class="terms_con">
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong>{toc}</nav>
				<div class="terms_body">
{secs}
					<p class="terms_date">시행일: {date}</p>
				</div>
			</div>'''




# ---------------------------------------------------------------- 시안 3 본문
def photo(name, alt=''):
    return f'<div class="view_photo"><img src="{IMG}{name}.jpg" alt="{alt}" loading="lazy"></div>'


B['greeting'] = f'''			<section class="quote_box" aria-labelledby="greet_q">
				<h2 id="greet_q" class="sr_only">센터장 인사</h2>
				{ic('quote')}
				<blockquote><p>골목 가게 하나가 문을 닫으면 그 골목의 불이 하나 꺼집니다. 센터는 그 불이 오래 켜져 있도록 돈 · 배움 · 정보를 한 창구에서 드립니다.</p></blockquote>
			</section>
			{photo('alley-shops', '해 질 녘 간판이 늘어선 골목 상가 거리')}
			<div class="greet_con sub_sec">
				<div>
					<p>2019년 다온시장 상인회 사무실 한 칸에서 시작한 센터는 지금 상담사 11명, 지원사업 14개를 운영합니다. 지난해 사장님 3,280명이 상담을 받았고, 그중 612곳이 지원사업에 선정됐습니다.</p>
					<p>신청서는 어렵고 기간은 짧습니다. 그래서 센터는 공고를 읽어 드리고, 서류를 같이 쓰고, 선정 뒤 정산까지 곁에 있으려고 합니다.</p>
				</div>
				<div>
					<p>2027년에는 찾아가는 상담 버스를 주 두 번에서 세 번으로 늘리고, 폐업을 고민하는 사장님을 위한 재기 상담을 따로 엽니다.</p>
					<p class="greet_sign">다온시 소상공인 · 상권지원센터장<strong>윤○○</strong></p>
				</div>
			</div>'''

B['work'] = f'''			<ol class="num_list">
				<li><b>01</b><strong>지원사업 운영</strong><p>점포 개선 · 디지털 전환 · 빈 점포 창업 등 한 해 14개 사업을 공고하고 심사합니다.</p></li>
				<li><b>02</b><strong>정책자금 연결</strong><p>신용보증재단과 함께 창업 · 경영 안정 · 시설 · 재도전 자금을 상담합니다.</p></li>
				<li><b>03</b><strong>교육 · 컨설팅</strong><p>세무 · 마케팅 · 매장 진열 교육과 1:1 컨설팅을 무료로 엽니다.</p></li>
				<li><b>04</b><strong>상권 분석</strong><p>골목 12곳의 유동인구 · 매출 · 빈 점포를 분기마다 조사해 공개합니다.</p></li>
			</ol>
			{photo('fund-stable', '카페 주인이 카운터에서 주문을 받는 모습')}
			<section class="sub_sec" aria-labelledby="flow_tit">
				<h2 class="sm_tit" id="flow_tit">상담은 이렇게 진행합니다</h2>
				<ol class="flow_list">
					<li><strong>전화 · 온라인 예약</strong><span>1577-0000 · 1:1 컨설팅 예약</span></li>
					<li><strong>첫 상담 (1시간)</strong><span>가게 상황과 필요한 지원 확인</span></li>
					<li><strong>지원 연결</strong><span>지원사업 · 자금 · 교육 중 맞는 것</span></li>
					<li><strong>신청 · 서류</strong><span>상담사가 같이 작성</span></li>
					<li><strong>3개월 뒤 다시 상담</strong><span>달라진 점 확인</span></li>
				</ol>
			</section>'''

B['location'] = f'''			<div class="map_box" role="img" aria-label="약도: 장터로와 물빛로가 만나는 곳 남쪽, 다온시장 입구 옆에 센터가 있습니다">
				<span class="map_road h1"></span><span class="map_road v1"></span><span class="map_road v2"></span>
				<span class="map_label l1">장터로</span><span class="map_label l2">물빛로</span>
				<span class="map_pin"><span>{ORG}</span>{ic('map-pin')}</span>
			</div>
			<div class="addr_bar">
				<strong>(54321) 다온시 장터로 112, 3층</strong><span>대표 전화 1577-0000</span>
				<button type="button" class="btn btn-line-dark sm" data-copy-url="다온시 장터로 112 다온시 소상공인 · 상권지원센터" data-copy-msg="주소를 복사했습니다.">{ic('copy')}주소 복사</button>
			</div>
			<div class="twin_con sub_sec">
				<section aria-labelledby="bus_tit">
					<h2 class="sm_tit" id="bus_tit">대중교통</h2>
					<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">대중교통으로 오는 길</caption><colgroup><col class="width25"><col></colgroup><tbody>
						<tr><th scope="row">버스</th><td>「다온시장 입구」 정류장 — 7, 22, 22-1, 501번</td></tr>
						<tr><th scope="row">지하철</th><td>다온역 3번 출구에서 걸어서 6분 (420m)</td></tr>
					</tbody></table></div>
				</section>
				<section aria-labelledby="park_tit">
					<h2 class="sm_tit" id="park_tit">주차 · 상담 버스</h2>
					<ul class="list_st_dot">
						<li><strong>다온시장 공영주차장 (지하 1층)</strong>상담 · 교육 참석자 2시간 무료</li>
						<li><strong>찾아가는 상담 버스</strong>매주 화 · 목 14:00 ~ 18:00, 골목 세 곳을 돕니다</li>
					</ul>
				</section>
			</div>'''

B['bizList'] = search_box('사업명 · 대상으로 찾기') + '\n' + bbs_top('''
				<label for="state_sel" class="sr_only">접수 상태</label>
				<select id="state_sel" class="form_select"><option value="">접수 상태 전체</option><option value="open">지금 신청할 수 있는 사업</option><option value="end">마감된 사업</option></select>''') + '\n' + LIST_UL
B['bizDetail'] = view_box()
B['eduList'] = search_box('교육 이름 · 강사로 찾기') + '\n' + bbs_top() + '\n' + LIST_UL
B['eduDetail'] = view_box()


def apply_form(what, done_msg, back_label):
    return steps([f'{what} 확인 · 동의', '신청자 정보', '확인']) + f'''
			<form id="apply_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">{what} 확인 · 동의</h2>
				<div class="dl_tb_group" id="course_sum"></div>
				<div class="sub_sec">
{agree_wrap(agree_block('agree_priv', '개인정보 수집 · 이용 동의', PRIV), agree_block('agree_true', '사실 확인 동의', '신청 내용이 사실과 다르면 선정을 취소하고 받은 지원을 돌려받을 수 있습니다.'), agree_block('agree_sms', '센터 소식 문자 받기', '새 공고와 교육 소식을 문자로 보냅니다.', False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="#" class="btn btn-line-dark" id="back_detail">{back_label}</a></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2"><span>다음</span>{arw()}</button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
{row(dl_row('<label for="ap_name">대표자</label>', '<input type="text" id="ap_name" name="name" class="form_control input300" readonly required>', small='회원 정보에서 가져옴', twin=True), dl_row('<label for="ap_shop">상호</label>', '<input type="text" id="ap_shop" name="shop" class="form_control" required maxlength="30">', twin=True))}
{row(dl_row('<label for="ap_phone">휴대전화</label>', '<input type="tel" id="ap_phone" name="phone" class="form_control input300" required data-check="phone" placeholder="010-0000-0000">'))}
{row(dl_row('<label for="ap_memo">남길 말</label>', '<textarea id="ap_memo" name="memo" class="form_control" maxlength="300" placeholder="상담사에게 미리 알릴 점 (300자 이내)"></textarea>', need=False))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3"><span>다음</span>{arw()}</button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">신청하기</button></div></div>
			</section>
			</form>
''' + done_panel(f'{what} 신청을 받았습니다', done_msg, f'<a href="{link("myApply")}" class="btn btn-primary">신청 내역 보기</a><a href="{link("biz")}" class="btn btn-line-dark">다른 공고 보기</a>')


B['bizForm'] = apply_form('지원사업', '서류 검토는 2주 걸립니다. 보완이 필요하면 담당자가 전화드립니다.', '공고로 돌아가기')
B['eduForm'] = apply_form('교육', '교육 전날 문자로 장소와 준비물을 알려 드립니다.', '교육으로 돌아가기')

FUNDS = [('f1', '창업 초기 자금', 'fund-startup', '최대 7,000만 원', '연 2.0% · 2년 거치 5년 상환', '창업 3년 이내'),
         ('f2', '경영 안정 자금', 'fund-stable', '최대 5,000만 원', '연 2.5% · 1년 거치 4년 상환', '업력 1년 이상'),
         ('f3', '시설 개선 자금', 'fund-facility', '최대 1억 원', '연 2.3% · 2년 거치 6년 상환', '리모델링 · 장비 교체'),
         ('f4', '재도전 특별 자금', 'fund-retry', '최대 3,000만 원', '연 1.8% · 2년 거치 5년 상환', '폐업 뒤 재창업 · 업종 전환')]
B['fund'] = '\t\t\t<ul class="info_list">\n' + '\n'.join(f'''				<li id="{i}">
					<div class="info_photo"><img src="{IMG}{p}.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>{n}</strong><span>{t}</span></div>
					<div class="info_body"><dl><div><dt>한도</dt><dd>{l}</dd></div><div><dt>금리 · 상환</dt><dd>{r}</dd></div></dl></div>
					<a href="{link('consult')}" class="btn btn-line-dark sm info_btn">상담 예약<span class="sr_only"> — {n}</span></a>
				</li>''' for i, n, p, l, r, t in FUNDS) + f'''
			</ul>
			<section class="sub_sec" aria-labelledby="fflow_tit">
				<h2 class="sm_tit" id="fflow_tit">자금 신청 순서</h2>
				<ol class="flow_list">
					<li><strong>센터 상담 예약</strong><span>필요한 자금 · 서류 확인</span></li>
					<li><strong>서류 준비</strong><span>사업자등록 · 매출 증빙 · 견적서</span></li>
					<li><strong>신용보증재단 심사</strong><span>2 ~ 3주</span></li>
					<li><strong>은행 대출 실행</strong><span>보증서로 대출</span></li>
				</ol>
				<div class="exp_wrap mt30"><p class="exp_txt">금리는 2026년 12월 기준이며, 보증료(연 0.5% 안팎)가 따로 붙습니다.</p></div>
			</section>'''

B['finder'] = f'''			<form id="finder_form" class="finder_ask" novalidate>
				<fieldset>
					<legend class="step_tit">지금 가장 필요한 것은 무엇인가요?</legend>
					<div class="pick_group">
						<span class="pick_item"><input type="radio" id="nd_1" name="need" value="start" required data-label="필요한 것"><label for="nd_1"><b>가게를 새로 열려고 해요</b><small>창업 3년 이내</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_2" name="need" value="sales" required><label for="nd_2"><b>매출이 줄었어요</b><small>운영비 · 손님 늘리기</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_3" name="need" value="store" required><label for="nd_3"><b>가게를 고치고 싶어요</b><small>간판 · 인테리어 · 장비</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_4" name="need" value="online" required><label for="nd_4"><b>온라인으로 팔고 싶어요</b><small>배달 · 예약 · 쇼핑몰</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_5" name="need" value="close" required><label for="nd_5"><b>문을 닫을까 고민돼요</b><small>폐업 · 재기</small></label></span>
					</div>
				</fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="submit" class="btn btn-primary lg"><span>맞는 지원 찾기</span>{arw()}</button></div></div>
			</form>
			<section class="step_panel sub_sec" id="finder_result" hidden aria-live="polite"></section>'''

B['shopMap'] = f'''			<div class="bbs_top">
				<div class="cate_list" id="map_chips" role="group" aria-label="업종 고르기"></div>
				<p class="total">지도에 보이는 가게 <strong id="shop_count">4</strong>곳</p>
			</div>
			<div class="map_page">
				<div class="map_board" role="group" aria-label="다온시 골목 가게 지도">
					<span class="map_area a1">물빛골목</span><span class="map_area a2">다온시장 2길</span><span class="map_area a3">역전 뒷길</span>
					<span class="map_road r1"><span>장터로</span></span><span class="map_road r2"><span>물빛로</span></span><span class="map_road r3"><span>역전로</span></span>
					<span class="map_river" aria-hidden="true"></span>
					<div class="map_pins" id="map_pins"></div>
				</div>
				<ul class="shop_list" id="shop_list" aria-label="가게 목록"></ul>
			</div>
			<p class="form_exp">지도에는 센터 지원을 받은 가게만 표시합니다. 가게 정보는 사장님 동의를 받아 올렸습니다.</p>'''

B['analysis'] = '''			<div class="history_tab" role="tablist" aria-label="골목 고르기" id="alley_tabs"></div>
			<div id="alley_panels"></div>
			<p class="form_exp mt30">자료: 2026년 3분기 다온시 상권 분석 (카드 매출 · 통신 유동인구 · 현장 조사). 매출은 표본 가게의 중간값입니다.</p>'''

ALLEYS = [('다온시장 2길', 'alley-market', '1974년에 생긴 전통시장 골목입니다. 2026년 아케이드 보수 뒤 주말 손님이 늘었습니다.', '86곳', '하루 6,400명', '4.6%'),
          ('물빛골목', 'alley-food', '하천을 따라 꽃집 · 빵집 · 공방이 모인 골목입니다. 매달 둘째 토요일 골목 장터가 열립니다.', '41곳', '하루 2,150명', '9.8%'),
          ('역전 뒷길', 'alley-shops', '다온역 뒤 오래된 상가 거리입니다. 빈 점포 청년 창업 지원으로 1년 사이 가게 7곳이 새로 열었습니다.', '53곳', '하루 8,900명', '12.1%')]
B['alley'] = '\t\t\t<ul class="alley_list">\n' + '\n'.join(f'''				<li><div class="alley_img"><img src="{IMG}{p}.jpg" alt="" loading="lazy"></div>
					<div class="alley_txt"><span class="alley_no">0{i + 1}</span><h2>{n}</h2><p>{d}</p>
					<dl><div><dt>가게</dt><dd>{s}</dd></div><div><dt>오가는 사람</dt><dd>{pp}</dd></div><div><dt>빈 점포</dt><dd>{em}</dd></div></dl>
					<a href="{link('analysis')}?tab={i}" class="link_more">{n} 상권 분석{ARROW}</a></div></li>''' for i, (n, p, d, s, pp, em) in enumerate(ALLEYS)) + '\n\t\t\t</ul>'

B['consult'] = steps(['분야 · 날짜 · 시간', '가게 정보', '확인']) + f'''
			<form id="consult_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="c1_tit">
				<h2 id="c1_tit" class="step_tit">분야 · 날짜 · 시간 고르기</h2>
				<fieldset class="sub_sec"><legend class="semi_tit">상담 분야</legend><div class="pick_group" id="pick_field"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">날짜 <small class="total">(평일, 2주 안)</small></legend><div class="pick_group" id="pick_date"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">시간</legend><div class="pick_group" id="pick_time"><p class="form_exp">날짜를 먼저 골라 주세요.</p></div></fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2"><span>다음</span>{arw()}</button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="c2_tit">
				<h2 id="c2_tit" class="step_tit">가게 정보</h2>
				<div class="dl_tb_group">
{row(dl_row('<label for="cs_shop">상호</label>', '<input type="text" id="cs_shop" name="shop" class="form_control" required maxlength="30">', twin=True), dl_row('<label for="cs_phone">연락처</label>', '<input type="tel" id="cs_phone" name="phone" class="form_control" required data-check="phone">', twin=True))}
{row(dl_row('상담 방식', '<fieldset><legend class="sr_only">상담 방식</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="md_1" name="mode" value="방문 상담" checked><label for="md_1">센터 방문</label></span><span class="designRadio"><input type="radio" id="md_2" name="mode" value="전화 상담"><label for="md_2">전화</label></span><span class="designRadio"><input type="radio" id="md_3" name="mode" value="가게 방문 상담"><label for="md_3">가게로 와 주세요</label></span></div></fieldset>'))}
{row(dl_row('<label for="cs_memo">궁금한 점</label>', '<textarea id="cs_memo" name="memo" class="form_control" required minlength="10" maxlength="500" placeholder="상담받고 싶은 내용을 10자 이상 적어 주세요."></textarea>'))}
				</div>
				<div class="sub_sec">
{agree_wrap(agree_block('agree_priv', '개인정보 수집 · 이용 동의', PRIV))}
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3"><span>다음</span>{arw()}</button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="c3_tit">
				<h2 id="c3_tit" class="step_tit">예약 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">예약하기</button></div></div>
			</section>
			</form>
''' + done_panel('상담을 예약했습니다', '상담 전날 문자로 다시 알려 드립니다. 마이페이지에서 바로 취소할 수 있습니다.', f'<a href="{link("myConsult")}" class="btn btn-primary">예약 내역 보기</a><a href="{link("edu")}" class="btn btn-line-dark">교육 보기</a>')

B['guide'] = f'''			<section aria-labelledby="g1">
				<h2 class="sm_tit" id="g1">교육 신청 순서</h2>
				<ol class="flow_list">
					<li><strong>회원가입 · 로그인</strong><span>사업장 정보 한 번 등록</span></li>
					<li><strong>교육 고르기</strong><span>한 달에 세 개까지</span></li>
					<li><strong>신청</strong><span>먼저 신청한 순서</span></li>
					<li><strong>전날 문자 안내</strong><span>장소 · 준비물</span></li>
				</ol>
			</section>
			<section class="sub_sec" aria-labelledby="g2">
				<h2 class="sm_tit" id="g2">알아 두세요</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">교육 · 상담 이용 기준</caption><colgroup><col class="width30"><col></colgroup><tbody>
					<tr><th scope="row">비용</th><td>교육 · 1:1 컨설팅 모두 무료</td></tr>
					<tr><th scope="row">컨설팅 횟수</th><td>한 사람이 한 해에 세 번까지</td></tr>
					<tr><th scope="row">결석</th><td>알리지 않고 두 번 빠지면 그해 남은 교육 신청 제한</td></tr>
					<tr><th scope="row">취소</th><td>교육 하루 전까지 마이페이지에서</td></tr>
				</tbody></table></div>
				<div class="btn_wrap"><div class="btn_right"><a href="{link('edu')}" class="btn btn-primary"><span>교육 보러 가기</span>{arw()}</a></div></div>
			</section>'''

MY_SUM = '''			<section class="my_summary" aria-labelledby="my_name">
				<div class="my_user"><strong id="my_name">회원</strong><span id="my_meta"></span></div>
				<dl class="my_count"><div><dt>지원 · 교육 신청</dt><dd id="cnt_course">0</dd></div><div><dt>상담 예약</dt><dd id="cnt_rental">0</dd></div></dl>
			</section>
			<div class="bbs_top">
				<div class="cate_list" id="cate_list" role="group" aria-label="상태 고르기"></div>
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>
''' + LIST_UL
B['myApply'] = MY_SUM
B['myConsult'] = MY_SUM

B['policy'] = terms_body([
    ('제1조 처리하는 개인정보 항목', '<ol class="list_st_dot"><li>회원가입: 아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일</li><li>지원사업 · 교육 신청: 상호, 사업자등록번호, 매출 증빙</li><li>상담 예약: 상담 분야, 궁금한 점</li></ol>'),
    ('제2조 처리 목적', '<p>지원사업 심사 · 선정 알림, 교육 · 상담 안내, 정책자금 연결, 통계(개인을 알아볼 수 없게 바꾼 것)에만 씁니다.</p>'),
    ('제3조 보유 기간', '<ol class="list_st_dot"><li>회원 정보: 탈퇴할 때까지</li><li>지원사업 서류: 지원이 끝나고 5년 (정산 감사)</li><li>상담 기록: 3년</li></ol>'),
    ('제4조 제3자 제공', '<p>정책자금 상담을 원하실 때만 동의를 받아 다온시 신용보증재단에 연락처를 드립니다.</p>'),
    ('제5조 개인정보 보호 담당', '<p>운영팀 정○○ · 1577-0000 · privacy@daon.example (가상)</p>'),
], '2026년 3월 1일')
B['terms'] = terms_body([
    ('제1조 목적', '<p>이 약관은 다온시 소상공인 · 상권지원센터 누리집 이용 조건과 절차를 정합니다.</p>'),
    ('제2조 회원가입', '<p>사업자 본인 정보로 가입합니다. 가게가 여러 곳이면 한 아이디에 사업장을 여러 개 등록합니다.</p>'),
    ('제3조 지원사업 신청', '<p>신청 내용이 사실과 다르면 선정을 취소하고 받은 지원을 돌려받을 수 있습니다.</p>'),
    ('제4조 교육 · 상담', '<p>알리지 않고 두 번 빠지면 그해 남은 교육 신청을 제한합니다.</p>'),
    ('제5조 게시물', '<p>광고 · 다른 사람을 헐뜯는 글은 알리지 않고 지울 수 있습니다. 이메일 주소를 무단으로 모으는 것을 거부합니다.</p>'),
], '2026년 3월 1일')

P = [
    ('about/greeting/greeting', 'greeting', '인사말', '센터가 무엇을 하려는 곳인지 말씀드립니다.', 'greeting', False, True),
    ('about/work/work', 'work', '하는 일', '센터가 하는 네 가지 일과 상담 순서입니다.', 'work', False, False),
    ('about/location/location', 'location', '오시는 길', '버스 · 지하철 · 주차와 찾아가는 상담 버스입니다.', 'location', False, False),
    ('support/biz/bizList', 'biz', '지원사업 공고', '접수 중인 지원사업을 분야별로 찾아 신청합니다.', 'bizList', True, False),
    ('support/biz/bizDetail', 'biz', '공고 보기', '지원 내용 · 대상 · 서류 · 절차를 확인합니다.', 'bizDetail', True, False),
    ('support/biz/bizForm', 'biz', '지원사업 신청', '세 단계로 신청하고 신청번호를 받습니다.', 'bizForm', True, True),
    ('support/fund/fund', 'fund', '정책자금 안내', '가게 사정에 맞는 정책자금 네 가지와 신청 순서입니다.', 'fund', False, False),
    ('support/finder/finder', 'finder', '맞춤 지원 찾기', '지금 필요한 것을 고르면 맞는 지원사업 · 자금 · 교육을 골라 드립니다.', 'finder', True, True),
    ('market/map/shopMap', 'shopMap', '가게 찾기 지도', '센터 지원을 받은 골목 가게를 지도에서 찾습니다.', 'shopMap', True, False),
    ('market/analysis/analysis', 'analysis', '상권 분석', '골목별 가게 수 · 오가는 사람 · 매출 · 빈 점포입니다.', 'analysis', True, False),
    ('market/alley/alley', 'alley', '골목상권 소개', '다온시 대표 골목 세 곳을 소개합니다.', 'alley', False, False),
    ('edu/edu/eduList', 'edu', '경영 교육', '세무 · 마케팅 · 디지털 교육을 날짜순으로 봅니다.', 'eduList', True, False),
    ('edu/edu/eduDetail', 'edu', '교육 보기', '때 · 장소 · 강사 · 순서를 확인합니다.', 'eduDetail', True, False),
    ('edu/edu/eduForm', 'edu', '교육 신청', '세 단계로 신청합니다.', 'eduForm', True, True),
    ('edu/consult/consultForm', 'consult', '1:1 컨설팅 예약', '분야 · 날짜 · 시간을 골라 무료 상담을 예약합니다.', 'consult', True, True),
    ('edu/guide/guide', 'guide', '교육 신청 안내', '신청 순서와 이용 기준입니다.', 'guide', False, False),
    ('community/notice/noticeList', 'notice', '공지사항', '지원사업 · 교육 · 센터 소식을 알립니다.', 'noticeList', True, False),
    ('community/notice/noticeDetail', 'notice', '공지 보기', '공지 내용과 첨부 파일을 확인합니다.', 'noticeDetail', True, False),
    ('community/archive/archiveList', 'archive', '자료실', '신청 서식 · 상권 분석 보고서 · 안내서를 내려받습니다.', 'archiveList', True, False),
    ('community/archive/archiveDetail', 'archive', '자료 보기', '자료 설명과 파일을 확인합니다.', 'archiveDetail', True, False),
    ('community/faq/faq', 'faq', '자주 묻는 질문', '지원사업 · 자금 · 교육 · 회원에 대해 자주 받는 질문입니다.', 'faq', True, False),
    ('community/qna/qnaList', 'qna', '묻고 답하기', '궁금한 점을 남기면 평일 이틀 안에 답합니다.', 'qnaList', True, False),
    ('community/qna/qnaDetail', 'qna', '질문 보기', '질문과 답변을 확인합니다.', 'qnaDetail', True, False),
    ('community/qna/qnaForm', 'qna', '질문 남기기', '분류와 제목, 내용을 적어 질문을 남깁니다.', 'qnaForm', True, True),
    ('mypage/apply/myApply', 'myApply', '신청 내역', '신청한 지원사업 · 교육을 확인하고 취소합니다.', 'myApply', True, False),
    ('mypage/consult/myConsult', 'myConsult', '상담 예약 내역', '예약한 상담을 확인하고 취소합니다.', 'myConsult', True, False),
    ('mypage/info/myInfo', 'myInfo', '회원정보 수정', '연락처와 알림 받기를 바꾸고, 탈퇴할 수 있습니다.', 'myInfo', True, True),
    ('member/login/login', 'login', '로그인', '아이디와 비밀번호로 로그인합니다.', 'login', True, False),
    ('member/join/join', 'join', '회원가입', '약관 동의 · 정보 입력 두 단계로 가입합니다.', 'join', True, False),
    ('member/find/find', 'find', '아이디 · 비밀번호 찾기', '가입할 때 쓴 휴대전화 번호로 찾습니다.', 'find', True, False),
    ('help/search/search', 'search', '통합검색', '지원사업 · 교육 · 공지 · 자료를 한 번에 찾습니다.', 'search', True, False),
    ('help/sitemap/sitemap', 'sitemap', '사이트맵', '누리집의 모든 화면입니다.', 'sitemap', False, False),
    ('help/policy/policy', 'policy', '개인정보처리방침', '센터가 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다.', 'policy', False, False),
    ('help/terms/terms', 'terms', '이용약관', '누리집 이용 조건과 절차입니다.', 'terms', False, False),
]


def write(rel, text):
    path = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(text)


def main():
    write('jsp/sian_3/include/header.jsp', build_header())
    write('jsp/sian_3/include/confirm.jsp', CONFIRM)
    for path, key, title, exp, bkey, js, narrow in P:
        css = ('sub', 'board', 'member') if path.startswith(('member/', 'mypage/info')) else ('sub', 'board')
        write(f'jsp/sian_3/{path}.jsp', page(path, key, title, exp, B[bkey], css, js, narrow))
    print(f'{len(P)} pages')


if __name__ == '__main__':
    main()
