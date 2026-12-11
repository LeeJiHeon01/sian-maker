# -*- coding: utf-8 -*-
"""시안 20 (해솔시 관광재단) 공통 조각 생성 : head · header(화면에서 띄운 알약 한 줄 + 하위 메뉴 작은 판 · 전체 화면 메뉴) · footer.
아직 없는 서브 화면 링크는 data-soon. 메뉴를 고치면 이 파일을 고치고 다시 돌린다: python tools/build_sian_20.py
"""
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', 'jsp', 'sian_20', 'include')
C = '${pageContext.request.contextPath}'

MENU = [
    ('재단 소개', ['인사말', '하는 일', '오시는 길']),
    ('축제 · 행사', ['겨울 빛 축제', '축제 달력', '행사 신청']),
    ('여행 코스', ['반나절 코스', '하루 코스', '1박 2일 코스', '테마 지도']),
    ('체험 · 예약', ['체험 예약', '해솔 나이트 패스', '예약 확인 · 취소']),
    ('관광 안내', ['관광 안내소', '교통 · 주차', '외국어 안내']),
    ('알림', ['공지사항', '보도자료', '여행 후기']),
    ('마이페이지', ['예약 내역', '찜한 코스', '회원정보 수정']),
]

HEAD = '''<%-- 시안 20 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<meta name="color-scheme" content="dark">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 카페24 써라운드 (카페24 무료 글꼴, layout.css @font-face) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="C/css/common/reset.css">
<link rel="stylesheet" href="C/css/sian_20/layout.css">
<link rel="stylesheet" href="C/css/sian_20/common.css">
<link rel="stylesheet" href="C/css/common/utilities.css">
<link rel="stylesheet" href="C/css/common/sian-tools.css">
<script src="C/js/common/boot.js"></script>
<script defer src="C/js/sian_20/mock-data.js"></script>
<script defer src="C/js/common/core.js"></script>
<script defer src="C/js/common/kit.js"></script>
<script defer src="C/js/sian_20/ui.js"></script>
'''.replace('C/', C + '/')


def header():
    gnb = []
    for i, (name, subs) in enumerate(MENU[:6], 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        gnb.append('\t\t\t\t<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_%d">%s</button>'
                   '<div class="sub_menu" id="sub_%d" hidden><ul class="sub_menu_list">%s</ul></div></li>' % (i, name, i, links))
    allm = []
    for i, (name, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s for s in subs)
        allm.append('\t\t\t<section aria-labelledby="all_tit_%d"><h2 id="all_tit_%d">%s</h2><ul class="all_sub">%s</ul></section>' % (i, i, name, links))
    return '''<%-- 시안 20 머리 : 화면에서 띄운 알약 한 줄(로고 · 메뉴 6 · 언어/로그인 알약 묶음 · 전체 메뉴) · 하위 메뉴 작은 판 · 전체 화면 메뉴 (tools/build_sian_20.py) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="header_row">
		<a class="logo" href="C/jsp/sian_20/index.jsp"><img src="C/img/sian_20/logo_mark.svg" alt="" width="36" height="36"><strong>해솔 관광재단</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
'''.replace('C/', C + '/') + '\n'.join(gnb) + '''
			</ul>
		</nav>
		<div class="util_pill"><a href="#" data-soon lang="en">EN</a><a href="#" data-soon>로그인</a></div>
		<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i></button>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_top">
		<a class="logo" href="C/jsp/sian_20/index.jsp"><img src="C/img/sian_20/logo_mark.svg" alt="" width="36" height="36"><strong>해솔 관광재단</strong><span class="sr_only">홈</span></a>
		<button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기"><i class="icon-x" aria-hidden="true"></i></button>
	</div>
	<nav class="all_menu_body" aria-label="전체 메뉴 목록">
'''.replace('C/', C + '/') + '\n'.join(allm) + '''
	</nav>
	<p class="all_menu_foot">관광 안내 전화 000-1330-0000 · 매일 09:00 ~ 21:00 (축제 기간 22:00까지)</p>
</div>
'''


def footer():
    return '''<%-- 시안 20 바닥 : 물결 윗선 · 큰 관광 안내 전화 · 안내소 운영 · 약관 · 알약 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="foot_wrap">
	<div class="inner">
		<div class="foot_top">
			<div class="foot_call">
				<p>관광 안내 전화</p>
				<a href="tel:00013300000" class="txt_num">000-1330-0000</a>
				<p>매일 09:00 ~ 21:00 · 한국어 · English · 日本語 · 中文</p>
			</div>
			<ul class="foot_links">
				<li><a href="#" data-soon class="policy_link">개인정보처리방침</a></li>
				<li><a href="#" data-soon>이용약관</a></li>
				<li><a href="#" data-soon>여행자 보험 안내</a></li>
				<li><a href="#" data-soon>찾아오는 길</a></li>
			</ul>
		</div>
		<div class="foot_bottom">
			<p>(재)해솔시 관광재단 · (00000) 해솔시 바닷길로 000 · 대표 000-000-0000</p>
			<p>© 2026 해솔시 관광재단. 이 화면은 디자인 시안이며 축제 · 장소 · 가격 · 연락처는 모두 가상입니다.</p>
		</div>
	</div>
	<a href="#top" class="top_btn"><i class="icon-arrow-up" aria-hidden="true"></i><span>위로</span></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="C/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
'''.replace('C/', C + '/')


os.makedirs(ROOT, exist_ok=True)
for name, body in (('head.jsp', HEAD), ('header.jsp', header()), ('footer.jsp', footer())):
    with open(os.path.join(ROOT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write(body)
    print('write', name)
