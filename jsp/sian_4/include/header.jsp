<%-- 시안 4 머리 : 본문 바로가기 · 투명 한 줄 헤더(내리면 띄운 캡슐) · 설명 붙은 하위 메뉴 판 · 전체 화면 메뉴 (tools/build_sian_4.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="header_row">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_4/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_4/logo_mark.svg" alt="" width="36" height="36"><strong>ORBIT WORKS</strong><span class="sr_only">오르빗웍스 홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_1">회사소개</button><div class="sub_menu" id="sub_1" hidden><div class="sub_menu_head"><strong>회사소개</strong><p>2014년 판교에서 시작한 제조 자동화 엔지니어링 회사입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon><strong>CEO 인사말</strong><span>대표이사가 전하는 회사의 방향</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>비전 · 핵심가치</strong><span>엔지니어링 원칙과 일하는 방식</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>연혁</strong><span>창업부터 312개 라인 구축까지</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>인증 · 특허</strong><span>ISO 9001 · 45001, 등록 특허 38건</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>오시는 길</strong><span>판교 본사와 전국 6개 서비스 거점</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_2">사업영역</button><div class="sub_menu" id="sub_2" hidden><div class="sub_menu_head"><strong>사업영역</strong><p>라인 설계부터 검사 · 로봇 · 데이터까지 한 팀이 구축합니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon><strong>스마트팩토리 구축</strong><span>MES · 설비 연동 · 라인 레이아웃</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>AI 품질검사</strong><span>비전 카메라와 딥러닝 불량 판정</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>산업용 로봇 자동화</strong><span>용접 · 이송 · 적재 로봇 셀</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>데이터 분석</strong><span>설비 가동률 · 불량 원인 분석</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_3">핵심기술</button><div class="sub_menu" id="sub_3" hidden><div class="sub_menu_head"><strong>핵심기술</strong><p>현장에서 검증한 자체 플랫폼과 판정 엔진입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon><strong>ORBIT OS</strong><span>공장 운영 통합 플랫폼</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>비전 AI 엔진</strong><span>외관 · 치수 불량 판정 모델</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>디지털 트윈</strong><span>라인 시뮬레이션과 병목 예측</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>엣지 컨트롤러</strong><span>설비 데이터 수집 장치</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_4">구축사례</button><div class="sub_menu" id="sub_4" hidden><div class="sub_menu_head"><strong>구축사례</strong><p>업종별로 구축한 라인과 도입 뒤 달라진 수치입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon><strong>전체 사례</strong><span>312개 라인 구축 기록</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>업종별 사례</strong><span>자동차 · 2차전지 · 반도체 · 식품</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>고객 인터뷰</strong><span>도입 기업 담당자의 이야기</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_5">고객지원</button><div class="sub_menu" id="sub_5" hidden><div class="sub_menu_head"><strong>고객지원</strong><p>도입 상담부터 유지보수까지 창구를 한곳에 모았습니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon><strong>프로젝트 문의</strong><span>구축 · 견적 상담 신청</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>자료실</strong><span>회사소개서 · 제품 카탈로그</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>공지 · 뉴스</strong><span>회사 소식과 전시회 일정</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li><li><a href="#" data-soon><strong>유지보수 접수</strong><span>장애 · 점검 요청 (24시간)</span><i class="icon-arrow-right" aria-hidden="true"></i></a></li></ul></div></li>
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
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_4/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_4/logo_mark.svg" alt="" width="36" height="36"><strong>ORBIT WORKS</strong><span class="sr_only">오르빗웍스 홈</span></a>
		<button type="button" class="all_close_btn" data-all-menu-close><i class="icon-x" aria-hidden="true"></i>닫기</button>
	</div>
	<nav class="all_menu_body" aria-label="전체 메뉴 목록">
		<div class="inner">
			<section aria-labelledby="all_tit_1"><h2 id="all_tit_1"><span>01</span>회사소개</h2><ul class="all_sub"><li><a href="#" data-soon>CEO 인사말</a></li><li><a href="#" data-soon>비전 · 핵심가치</a></li><li><a href="#" data-soon>연혁</a></li><li><a href="#" data-soon>인증 · 특허</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></section>
			<section aria-labelledby="all_tit_2"><h2 id="all_tit_2"><span>02</span>사업영역</h2><ul class="all_sub"><li><a href="#" data-soon>스마트팩토리 구축</a></li><li><a href="#" data-soon>AI 품질검사</a></li><li><a href="#" data-soon>산업용 로봇 자동화</a></li><li><a href="#" data-soon>데이터 분석</a></li></ul></section>
			<section aria-labelledby="all_tit_3"><h2 id="all_tit_3"><span>03</span>핵심기술</h2><ul class="all_sub"><li><a href="#" data-soon>ORBIT OS</a></li><li><a href="#" data-soon>비전 AI 엔진</a></li><li><a href="#" data-soon>디지털 트윈</a></li><li><a href="#" data-soon>엣지 컨트롤러</a></li></ul></section>
			<section aria-labelledby="all_tit_4"><h2 id="all_tit_4"><span>04</span>구축사례</h2><ul class="all_sub"><li><a href="#" data-soon>전체 사례</a></li><li><a href="#" data-soon>업종별 사례</a></li><li><a href="#" data-soon>고객 인터뷰</a></li></ul></section>
			<section aria-labelledby="all_tit_5"><h2 id="all_tit_5"><span>05</span>고객지원</h2><ul class="all_sub"><li><a href="#" data-soon>프로젝트 문의</a></li><li><a href="#" data-soon>자료실</a></li><li><a href="#" data-soon>공지 · 뉴스</a></li><li><a href="#" data-soon>유지보수 접수</a></li></ul></section>
		</div>
	</nav>
	<div class="all_menu_foot"><div class="inner"><p><strong>대표 전화 031-8040-2700</strong> · 평일 08:30 ~ 18:00</p><p>유지보수 접수 24시간 · service@orbitworks.example</p></div></div>
</div>
