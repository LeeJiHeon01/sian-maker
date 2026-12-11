# -*- coding: utf-8 -*-
"""시안 19 (가온대학교 산학협력단) 공통 조각 생성 : head · header(위 얇은 띠 + 아래 붙어 따라오는 메뉴 줄, 하위 메뉴는 아래 가로 띠 · 위에서 내려오는 시트 전체 메뉴) · footer.
아직 없는 서브 화면 링크는 data-soon. 메뉴를 고치면 이 파일을 고치고 다시 돌린다: python tools/build_sian_19.py
"""
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', 'jsp', 'sian_19', 'include')
C = '${pageContext.request.contextPath}'

MENU = [
    ('산학협력단 소개', ['단장 인사말', '조직 · 담당자', '규정 · 서식', '찾아오는 길']),
    ('기술이전 · 사업화', ['이전 가능 기술', '기술이전 절차', '기술 상담 신청', '사업화 성공 사례']),
    ('연구지원', ['연구비 관리', '연구윤리 · 보안', '공동기기 예약', '연구 성과 보고']),
    ('기업협력', ['가족회사 가입', '공동연구 제안', '현장실습 · 인턴십', '기업 애로 기술 지도']),
    ('창업지원', ['교원 · 학생 창업', '창업보육실 입주', '시제품 제작실']),
    ('알림', ['공지사항', '산학 공고', '연구 성과 소식', '자료실']),
    ('마이페이지', ['신청 내역', '가족회사 정보', '회원정보 수정']),
]

HEAD = '''<%-- 시안 19 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 에스코어 드림 (S-Core 무료 글꼴, layout.css @font-face) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="C/css/common/reset.css">
<link rel="stylesheet" href="C/css/sian_19/layout.css">
<link rel="stylesheet" href="C/css/sian_19/common.css">
<link rel="stylesheet" href="C/css/common/utilities.css">
<link rel="stylesheet" href="C/css/common/sian-tools.css">
<script src="C/js/common/boot.js"></script>
<script defer src="C/js/sian_19/mock-data.js"></script>
<script defer src="C/js/common/core.js"></script>
<script defer src="C/js/common/kit.js"></script>
<script defer src="C/js/sian_19/ui.js"></script>
'''.replace('C/', C + '/')


def header():
    gnb = []
    for i, (name, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        gnb.append('\t\t\t\t<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_%d">%s</button>'
                   '<div class="sub_menu" id="sub_%d" hidden><div class="inner"><strong>%s</strong><ul class="sub_menu_list">%s</ul></div></div></li>'
                   % (i, name, i, name, links))
    allm = []
    for i, (name, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        allm.append('\t\t\t\t<section aria-labelledby="all_tit_%d"><h2 id="all_tit_%d">%s</h2><ul class="all_sub">%s</ul></section>' % (i, i, name, links))
    return '''<%-- 시안 19 머리 : 위 얇은 초록 띠(대학 홈 · 연구지원시스템 · English) + 붙어 따라오는 흰 메뉴 줄 · 하위 메뉴는 아래 가로 띠 · 전체 메뉴는 위에서 내려오는 시트 (tools/build_sian_19.py) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<div class="top_menu">
	<div class="inner">
		<ul>
			<li><a href="#" data-soon>가온대학교 홈</a></li>
			<li><a href="#" data-soon>연구지원시스템</a></li>
			<li><a href="#" data-soon lang="en">English</a></li>
		</ul>
		<a href="#" data-soon>로그인</a>
	</div>
</div>
<header class="header_wrap">
	<div class="inner header_row">
		<a class="logo" href="C/jsp/sian_19/index.jsp"><img src="C/img/sian_19/logo_mark.svg" alt="" width="34" height="40"><span><small>가온대학교</small><strong>산학협력단</strong></span><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
'''.replace('C/', C + '/') + '\n'.join(gnb) + '''
			</ul>
		</nav>
		<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><span>전체</span><i class="icon-plus" aria-hidden="true"></i></button>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer data-dim-close role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_sheet">
		<div class="inner">
			<div class="all_menu_top">
				<p>전체 메뉴</p>
				<button type="button" class="all_close_btn" data-all-menu-close><i class="icon-x" aria-hidden="true"></i>닫기</button>
			</div>
			<nav class="all_menu_body" aria-label="전체 메뉴 목록">
'''.replace('C/', C + '/') + '\n'.join(allm) + '''
			</nav>
		</div>
	</div>
</div>
'''


def footer():
    cols = ''.join('<section><h2>%s</h2><ul>%s</ul></section>' % (n, ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)) for n, subs in MENU[:6])
    return '''<%-- 시안 19 바닥 : 짙은 초록 · 사이트맵 6열 · 주소 줄 · 네모 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="foot_wrap">
	<div class="inner">
		<nav class="foot_cols" aria-label="사이트맵">''' + cols + '''</nav>
		<div class="foot_bottom">
			<div class="foot_left">
				<strong>가온대학교 산학협력단</strong>
				<address>(00000) 가온시 대학로 000 연구협력관 2층 · 대표 전화 000-123-4500 · uicf@gaon.example</address>
				<p>© 2026 가온대학교 산학협력단. 이 화면은 디자인 시안이며 대학 · 기술 · 인물 · 연락처는 모두 가상입니다.</p>
			</div>
			<ul class="foot_links">
				<li><a href="#" data-soon class="policy_link">개인정보처리방침</a></li>
				<li><a href="#" data-soon>연구윤리 제보</a></li>
				<li><a href="#" data-soon>청렴 신고</a></li>
			</ul>
		</div>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><i class="icon-chevron-up" aria-hidden="true"></i></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="C/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
'''.replace('C/', C + '/')


os.makedirs(ROOT, exist_ok=True)
for name, body in (('head.jsp', HEAD), ('header.jsp', header()), ('footer.jsp', footer())):
    with open(os.path.join(ROOT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write(body)
    print('write', name)
