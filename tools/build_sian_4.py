# -*- coding: utf-8 -*-
"""시안 4 (오르빗웍스) 공통 조각 생성 : head · header(설명 붙은 하위 메뉴 판 · 전체 화면 메뉴) · footer.
아직 없는 서브 화면 링크는 data-soon. 메뉴를 고치면 이 파일을 고치고 다시 돌린다: python tools/build_sian_4.py
"""
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', 'jsp', 'sian_4', 'include')
C = '${pageContext.request.contextPath}'

# (1단계 이름, 영문, 한 줄 설명, [(하위 이름, 한 줄 설명)])
MENU = [
    ('회사소개', 'COMPANY', '2014년 판교에서 시작한 제조 자동화 엔지니어링 회사입니다.', [
        ('CEO 인사말', '대표이사가 전하는 회사의 방향'),
        ('비전 · 핵심가치', '엔지니어링 원칙과 일하는 방식'),
        ('연혁', '창업부터 312개 라인 구축까지'),
        ('인증 · 특허', 'ISO 9001 · 45001, 등록 특허 38건'),
        ('오시는 길', '판교 본사와 전국 6개 서비스 거점'),
    ]),
    ('사업영역', 'BUSINESS', '라인 설계부터 검사 · 로봇 · 데이터까지 한 팀이 구축합니다.', [
        ('스마트팩토리 구축', 'MES · 설비 연동 · 라인 레이아웃'),
        ('AI 품질검사', '비전 카메라와 딥러닝 불량 판정'),
        ('산업용 로봇 자동화', '용접 · 이송 · 적재 로봇 셀'),
        ('데이터 분석', '설비 가동률 · 불량 원인 분석'),
    ]),
    ('핵심기술', 'TECHNOLOGY', '현장에서 검증한 자체 플랫폼과 판정 엔진입니다.', [
        ('ORBIT OS', '공장 운영 통합 플랫폼'),
        ('비전 AI 엔진', '외관 · 치수 불량 판정 모델'),
        ('디지털 트윈', '라인 시뮬레이션과 병목 예측'),
        ('엣지 컨트롤러', '설비 데이터 수집 장치'),
    ]),
    ('구축사례', 'PROJECTS', '업종별로 구축한 라인과 도입 뒤 달라진 수치입니다.', [
        ('전체 사례', '312개 라인 구축 기록'),
        ('업종별 사례', '자동차 · 2차전지 · 반도체 · 식품'),
        ('고객 인터뷰', '도입 기업 담당자의 이야기'),
    ]),
    ('고객지원', 'SUPPORT', '도입 상담부터 유지보수까지 창구를 한곳에 모았습니다.', [
        ('프로젝트 문의', '구축 · 견적 상담 신청'),
        ('자료실', '회사소개서 · 제품 카탈로그'),
        ('공지 · 뉴스', '회사 소식과 전시회 일정'),
        ('유지보수 접수', '장애 · 점검 요청 (24시간)'),
    ]),
]

HEAD = '''<%-- 시안 4 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS (페이지 CSS · JS는 각 화면에서 이어서 건다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 Wanted Sans (SIL OFL) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/wanteddev/wanted-sans@v1.0.3/packages/wanted-sans/fonts/webfonts/variable/split/WantedSansVariable.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="C/css/common/reset.css">
<link rel="stylesheet" href="C/css/sian_4/layout.css">
<link rel="stylesheet" href="C/css/sian_4/common.css">
<link rel="stylesheet" href="C/css/common/utilities.css">
<link rel="stylesheet" href="C/css/common/sian-tools.css">
<script src="C/js/common/boot.js"></script>
<script defer src="C/js/sian_4/mock-data.js"></script>
<script defer src="C/js/common/core.js"></script>
<script defer src="C/js/common/kit.js"></script>
<script defer src="C/js/sian_4/ui.js"></script>
'''.replace('C/', C + '/')


def header():
    gnb = []
    for i, (name, en, exp, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon><strong>%s</strong><span>%s</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li>' % s for s in subs)
        gnb.append('\t\t\t\t<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_%d">%s</button>'
                   '<div class="sub_menu" id="sub_%d" hidden><div class="sub_menu_head"><strong>%s</strong><p>%s</p></div><ul class="sub_menu_list">%s</ul></div></li>'
                   % (i, name, i, name, exp, links))
    allm = []
    for i, (name, en, exp, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s[0] for s in subs)
        allm.append('\t\t\t<section aria-labelledby="all_tit_%d"><h2 id="all_tit_%d"><span>0%d</span>%s</h2><ul class="all_sub">%s</ul></section>' % (i, i, i, name, links))
    return '''<%-- 시안 4 머리 : 본문 바로가기 · 투명 한 줄 헤더(내리면 띄운 캡슐) · 설명 붙은 하위 메뉴 판 · 전체 화면 메뉴 (tools/build_sian_4.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="header_row">
		<a class="logo" href="C/jsp/sian_4/index.jsp"><img src="C/img/sian_4/logo_mark.svg" alt="" width="36" height="36"><strong>ORBIT WORKS</strong><span class="sr_only">오르빗웍스 홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
''' .replace('C/', C + '/') + '\n'.join(gnb) + '''
			</ul>
		</nav>
		<div class="util_menu">
			<p class="lang_btn"><b>KOR</b><span aria-hidden="true">/</span><a href="#" data-soon lang="en">ENG</a></p>
			<a href="#contact" class="cta_btn">프로젝트 문의<i class="icon-arrow-right" aria-hidden="true"></i></a>
			<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i></button>
		</div>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_top">
		<a class="logo" href="C/jsp/sian_4/index.jsp"><img src="C/img/sian_4/logo_mark.svg" alt="" width="36" height="36"><strong>ORBIT WORKS</strong><span class="sr_only">오르빗웍스 홈</span></a>
		<button type="button" class="all_close_btn" data-all-menu-close><i class="icon-x" aria-hidden="true"></i>닫기</button>
	</div>
	<nav class="all_menu_body" aria-label="전체 메뉴 목록">
		<div class="inner">
'''.replace('C/', C + '/') + '\n'.join(allm) + '''
		</div>
	</nav>
	<div class="all_menu_foot"><div class="inner"><p><strong>대표 전화 031-8040-2700</strong> · 평일 08:30 ~ 18:00</p><p>유지보수 접수 24시간 · service@orbitworks.example</p></div></div>
</div>
'''


def footer():
    cols = []
    for i, (name, en, exp, subs) in enumerate(MENU, 1):
        links = ''.join('<li><a href="#" data-soon>%s</a></li>' % s[0] for s in subs)
        cols.append('<section><h2>%s</h2><ul>%s</ul></section>' % (name, links))
    return '''<%-- 시안 4 바닥 : 큰 워드마크 · 회사 정보 · 사이트맵 5열 · 약관 · 진행률 원 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="foot_wrap">
	<div class="inner">
		<div class="foot_mark">
			<strong aria-hidden="true">ORBIT<span>.</span>WORKS</strong>
			<p>데이터와 자동화 기술로 제조 현장의 라인 · 검사 · 로봇 · 데이터를 하나로 잇습니다.</p>
		</div>
		<div class="foot_body">
			<div class="foot_info">
				<a href="tel:03180402700" class="foot_call">031-8040-2700</a>
				<p>(주)오르빗웍스 · 대표이사 정○○ · 사업자등록번호 214-88-0○○○○</p>
				<address>(13487) 경기도 성남시 분당구 판교역로 000, 오르빗타워 7층</address>
				<p>sales@orbitworks.example · 평일 08:30 ~ 18:00</p>
			</div>
			<nav class="foot_cols" aria-label="사이트맵">''' + ''.join(cols) + '''</nav>
		</div>
		<div class="foot_bottom">
			<ul class="foot_links">
				<li><a href="#" data-soon class="policy_link">개인정보처리방침</a></li>
				<li><a href="#" data-soon>이용약관</a></li>
				<li><a href="#" data-soon>윤리경영 제보</a></li>
			</ul>
			<p>© 2026 ORBIT WORKS. 이 화면은 디자인 시안이며 회사 · 고객사 · 수치 · 연락처는 모두 가상입니다.</p>
		</div>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><svg viewBox="0 0 36 36" aria-hidden="true"><circle class="ring_bg" cx="18" cy="18" r="15.9" pathLength="100"/><circle class="ring_fill" cx="18" cy="18" r="15.9" pathLength="100"/></svg><i class="icon-arrow-up" aria-hidden="true"></i></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="C/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
'''.replace('C/', C + '/')


os.makedirs(ROOT, exist_ok=True)
for name, body in (('head.jsp', HEAD), ('header.jsp', header()), ('footer.jsp', footer())):
    with open(os.path.join(ROOT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write(body)
    print('write', name)
