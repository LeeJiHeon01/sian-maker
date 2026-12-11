# -*- coding: utf-8 -*-
"""시안 21 (든든세이프) 공통 조각 생성 : head · header(먹색 한 줄 + 읽은 만큼 차오르는 빨간 선, 하위 메뉴는 설명 붙은 전체 폭 판 · 오른쪽 서랍 전체 메뉴) · footer.
아직 없는 서브 화면 링크는 data-soon. 메뉴를 고치면 이 파일을 고치고 다시 돌린다: python tools/build_sian_21.py
"""
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', 'jsp', 'sian_21', 'include')
C = '${pageContext.request.contextPath}'

MENU = [
    ('회사 소개', '1998년부터 소화기와 방염 자재를 만드는 회사입니다.', ['회사 개요', '연혁', '공장 · 연구소', '오시는 길']),
    ('제품', '형식승인을 받은 소화기 · 방염 자재 · 유도등입니다.', ['분말 소화기', '주방용 K급 소화기', '방염 커튼 · 시트', '비상 유도등']),
    ('수량 계산', '건물 용도와 면적으로 필요한 소화기 수를 셉니다.', ['소화기 수량 계산', '방염 대상 확인']),
    ('교육 · 점검', '관리자 소방 교육과 정기 점검을 예약합니다.', ['소방 안전 교육', '정기 점검 예약', '교체 알림 신청']),
    ('자료실', '카탈로그 · 시험성적서 · 형식승인서를 내려받습니다.', ['카탈로그', '시험성적서', '형식승인서', '사용 설명 영상']),
    ('고객지원', '견적 · A/S · 대리점 찾기 창구입니다.', ['견적 문의', 'A/S 접수', '대리점 찾기', '자주 묻는 질문']),
]

HEAD = '''<%-- 시안 21 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 Paperlogy (SIL OFL, layout.css @font-face) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="C/css/common/reset.css">
<link rel="stylesheet" href="C/css/sian_21/layout.css">
<link rel="stylesheet" href="C/css/sian_21/common.css">
<link rel="stylesheet" href="C/css/common/utilities.css">
<link rel="stylesheet" href="C/css/common/sian-tools.css">
<script src="C/js/common/boot.js"></script>
<script defer src="C/js/sian_21/mock-data.js"></script>
<script defer src="C/js/common/core.js"></script>
<script defer src="C/js/common/kit.js"></script>
<script defer src="C/js/sian_21/ui.js"></script>
'''.replace('C/', C + '/')


def header():
    gnb = []
    for i, (name, exp, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        gnb.append('\t\t\t\t<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_%d">%s</button>'
                   '<div class="sub_menu" id="sub_%d" hidden><div class="inner"><div class="sub_menu_head"><strong>%s</strong><p>%s</p></div><ul class="sub_menu_list">%s</ul></div></div></li>'
                   % (i, name, i, name, exp, links))
    allm = []
    for i, (name, exp, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        allm.append('\t\t\t<section aria-labelledby="all_tit_%d"><h2 id="all_tit_%d">%s</h2><ul class="all_sub">%s</ul></section>' % (i, i, name, links))
    return '''<%-- 시안 21 머리 : 먹색 한 줄(붙어 따라옴 + 읽은 만큼 차오르는 빨간 선) · 설명 붙은 전체 폭 하위 메뉴 · 오른쪽 서랍 전체 메뉴 (tools/build_sian_21.py) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="inner header_row">
		<a class="logo" href="C/jsp/sian_21/index.jsp"><img src="C/img/sian_21/logo_mark.svg" alt="" width="36" height="36"><strong>든든세이프</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
'''.replace('C/', C + '/') + '\n'.join(gnb) + '''
			</ul>
		</nav>
		<a href="#" class="quote_btn" data-soon>견적 문의</a>
		<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i></button>
	</div>
	<span class="read_line" aria-hidden="true"></span>
</header>
<div class="all_menu" id="all_menu" data-layer data-dim-close role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_panel">
		<div class="all_menu_top"><p>전체 메뉴</p><button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기"><i class="icon-x" aria-hidden="true"></i></button></div>
		<nav class="all_menu_body" aria-label="전체 메뉴 목록">
'''.replace('C/', C + '/') + '\n'.join(allm) + '''
		</nav>
		<p class="all_menu_foot"><strong>A/S 접수 000-7119-0000</strong>평일 08:00 ~ 18:00 · 긴급 출동 24시간</p>
	</div>
</div>
'''


def footer():
    cols = ''.join('<section><h2>%s</h2><ul>%s</ul></section>' % (n, ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)) for n, e, subs in (MENU[1], MENU[3], MENU[5]))
    return '''<%-- 시안 21 바닥 : 사선 줄무늬 윗띠 · 밝은 회색 · 회사 정보 + 메뉴 3열 · 네모 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="foot_wrap">
	<div class="foot_stripe" aria-hidden="true"></div>
	<div class="inner foot_body">
		<div class="foot_left">
			<a class="logo" href="C/jsp/sian_21/index.jsp"><img src="C/img/sian_21/logo_mark.svg" alt="" width="36" height="36"><strong>든든세이프</strong><span class="sr_only">홈</span></a>
			<address>(주)든든세이프 · 대표 박○○ · 사업자등록번호 000-81-0○○○○<br>(00000) 경기도 ○○시 산단로 000 · 견적 000-7119-0001</address>
		</div>
		<nav class="foot_cols" aria-label="사이트맵">'''.replace('C/', C + '/') + cols + '''</nav>
	</div>
	<div class="inner foot_bottom">
		<ul class="foot_links"><li><a href="#" data-soon class="policy_link">개인정보처리방침</a></li><li><a href="#" data-soon>이용약관</a></li><li><a href="#" data-soon>윤리경영</a></li></ul>
		<p>© 2026 DUNDUN SAFE. 이 화면은 디자인 시안이며 회사 · 제품 · 인증 번호 · 연락처는 모두 가상입니다.</p>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><i class="icon-arrow-up" aria-hidden="true"></i></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="C/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
'''.replace('C/', C + '/')


os.makedirs(ROOT, exist_ok=True)
for name, body in (('head.jsp', HEAD), ('header.jsp', header()), ('footer.jsp', footer())):
    with open(os.path.join(ROOT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write(body)
    print('write', name)
