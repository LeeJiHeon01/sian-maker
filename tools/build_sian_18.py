# -*- coding: utf-8 -*-
"""시안 18 (동해산업진흥원) 공통 조각 생성 : head · header(항목별 작은 카드 하위 메뉴 · 왼쪽 서랍 전체 메뉴) · footer.
아직 없는 서브 화면 링크는 data-soon. 메뉴를 고치면 이 파일을 고치고 다시 돌린다: python tools/build_sian_18.py
"""
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', 'jsp', 'sian_18', 'include')
C = '${pageContext.request.contextPath}'

# (1단계 이름, 담당 · 전화, [하위 이름])
MENU = [
    ('진흥원 소개', '경영기획팀 033-912-4510', ['인사말', '설립 목적 · 연혁', '조직 · 연락처', '오시는 길']),
    ('기업지원사업', '기업지원팀 033-912-4520', ['기술개발 지원', '판로 · 수출 지원', '인력 · 교육 지원', '창업 · 입주 지원', '맞춤 지원사업 찾기']),
    ('사업공고', '기업지원팀 033-912-4521', ['공고 목록', '선정 결과', '사업 설명회']),
    ('교육 · 행사', '인재육성팀 033-912-4530', ['교육 신청', '행사 일정', '신청 확인 · 취소']),
    ('입주기업', '창업보육팀 033-912-4540', ['입주 안내', '입주기업 소개', '공간 · 장비 예약']),
    ('알림마당', '대외협력팀 033-912-4550', ['공지사항', '보도자료', '자료실', '자주 묻는 질문']),
    ('마이페이지', '회원 문의 033-912-4500', ['신청 내역', '기업 정보 관리', '회원정보 수정']),
]

HEAD = '''<%-- 시안 18 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS (페이지 CSS · JS는 각 화면에서 이어서 건다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 SUIT (SIL OFL) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/sun-typeface/SUIT@2.0.5/fonts/variable/woff2/SUIT-Variable.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="C/css/common/reset.css">
<link rel="stylesheet" href="C/css/sian_18/layout.css">
<link rel="stylesheet" href="C/css/sian_18/common.css">
<link rel="stylesheet" href="C/css/common/utilities.css">
<link rel="stylesheet" href="C/css/common/sian-tools.css">
<script src="C/js/common/boot.js"></script>
<script defer src="C/js/sian_18/mock-data.js"></script>
<script defer src="C/js/common/core.js"></script>
<script defer src="C/js/common/kit.js"></script>
<script defer src="C/js/sian_18/ui.js"></script>
'''.replace('C/', C + '/')


def header():
    gnb = []
    for i, (name, owner, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        gnb.append('\t\t\t\t<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_%d">%s</button>'
                   '<div class="sub_menu" id="sub_%d" hidden><ul class="sub_menu_list">%s</ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>%s</p></div></li>'
                   % (i, name, i, links, owner))
    allm = []
    for i, (name, owner, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        allm.append('\t\t\t<section aria-labelledby="all_tit_%d"><h2 id="all_tit_%d"><span>%02d</span>%s</h2><ul class="all_sub">%s</ul></section>' % (i, i, i, name, links))
    return '''<%-- 시안 18 머리 : 본문 바로가기 · 흰 한 줄 헤더(내리면 숨고 올리면 나옴) · 항목별 작은 카드 하위 메뉴 · 왼쪽 서랍 전체 메뉴(검색 포함) (tools/build_sian_18.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="inner header_row">
		<a class="logo" href="C/jsp/sian_18/index.jsp"><img src="C/img/sian_18/logo_mark.svg" alt="" width="40" height="40"><strong>동해산업진흥원</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
'''.replace('C/', C + '/') + '\n'.join(gnb) + '''
			</ul>
		</nav>
		<div class="util_menu">
			<button type="button" class="util_btn" data-open="all_menu" aria-label="통합검색 열기"><i class="icon-search" aria-hidden="true"></i></button>
			<a href="#" class="util_login" data-soon><i class="icon-user" aria-hidden="true"></i>로그인</a>
			<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i><span>메뉴</span></button>
		</div>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer data-dim-close role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_panel">
		<div class="all_menu_top">
			<a class="logo" href="C/jsp/sian_18/index.jsp"><img src="C/img/sian_18/logo_mark.svg" alt="" width="40" height="40"><strong>동해산업진흥원</strong><span class="sr_only">홈</span></a>
			<button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기"><i class="icon-x" aria-hidden="true"></i></button>
		</div>
		<form class="all_search" action="#" data-soon role="search">
			<label for="all_q" class="sr_only">통합검색</label>
			<input type="search" id="all_q" name="q" class="form_control" placeholder="공고 · 교육 · 기업 이름으로 찾기" data-autofocus>
			<button type="submit" class="btn-icon" aria-label="검색"><i class="icon-search" aria-hidden="true"></i></button>
		</form>
		<nav class="all_menu_body" aria-label="전체 메뉴 목록">
'''.replace('C/', C + '/') + '\n'.join(allm) + '''
		</nav>
		<p class="all_menu_foot"><strong>기업 지원 상담 033-912-4500</strong>평일 09:00 ~ 18:00 · 점심 12:00 ~ 13:00</p>
	</div>
</div>
'''


SITES = [
    ('본원', '(25700) 강원특별자치도 동해시 해오름로 000, 동해산업진흥원 4층', '033-912-4500'),
    ('북평 산단 지원센터', '(25705) 강원특별자치도 동해시 북평산단로 000, 기업지원동 2층', '033-912-4600'),
    ('창업보육센터', '(25712) 강원특별자치도 동해시 새벽길 000, 창업보육동 1층', '033-912-4700'),
]


def footer():
    sites = ''.join('<li><strong>%s</strong><address>%s</address><a href="tel:%s">%s</a></li>' % (n, a, t.replace('-', ''), t) for n, a, t in SITES)
    return '''<%-- 시안 18 바닥 : 흰 판 · 굵은 윗선 · 로고와 운영 시간 · 사업장 3곳 칸 · 약관 줄 · 알약 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="foot_wrap">
	<div class="inner">
		<div class="foot_top">
			<div class="foot_left">
				<a class="logo" href="C/jsp/sian_18/index.jsp"><img src="C/img/sian_18/logo_mark.svg" alt="" width="40" height="40"><strong>동해산업진흥원</strong><span class="sr_only">홈</span></a>
				<p>평일 09:00 ~ 18:00 (점심 12:00 ~ 13:00) · 주말 · 공휴일 휴무</p>
				<p>사업자등록번호 222-82-0○○○○ · 원장 김○○</p>
			</div>
			<ul class="foot_sites">'''.replace('C/', C + '/') + sites + '''</ul>
		</div>
		<div class="foot_bottom">
			<ul class="foot_links">
				<li><a href="#" data-soon class="policy_link">개인정보처리방침</a></li>
				<li><a href="#" data-soon>이용약관</a></li>
				<li><a href="#" data-soon>영상정보처리기기 운영방침</a></li>
				<li><a href="#" data-soon>경영공시</a></li>
			</ul>
			<p>© 2026 동해산업진흥원. 이 화면은 디자인 시안이며 주소 · 연락처 · 수치 · 기업명은 가상입니다.</p>
		</div>
	</div>
	<a href="#top" class="top_btn"><i class="icon-arrow-up" aria-hidden="true"></i>맨 위로</a>
</footer>
<nav aria-label="시안 보기 도구"><a href="C/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
'''.replace('C/', C + '/')


os.makedirs(ROOT, exist_ok=True)
for name, body in (('head.jsp', HEAD), ('header.jsp', header()), ('footer.jsp', footer())):
    with open(os.path.join(ROOT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write(body)
    print('write', name)
