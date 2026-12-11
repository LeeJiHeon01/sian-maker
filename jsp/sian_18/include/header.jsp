<%-- 시안 18 머리 : 본문 바로가기 · 흰 한 줄 헤더(내리면 숨고 올리면 나옴) · 항목별 작은 카드 하위 메뉴 · 왼쪽 서랍 전체 메뉴(검색 포함) (tools/build_sian_18.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="inner header_row">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_18/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_18/logo_mark.svg" alt="" width="40" height="40"><strong>동해산업진흥원</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_1">진흥원 소개</button><div class="sub_menu" id="sub_1" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>인사말</a></li><li><a href="#" data-soon>설립 목적 · 연혁</a></li><li><a href="#" data-soon>조직 · 연락처</a></li><li><a href="#" data-soon>오시는 길</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>경영기획팀 033-912-4510</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_2">기업지원사업</button><div class="sub_menu" id="sub_2" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>기술개발 지원</a></li><li><a href="#" data-soon>판로 · 수출 지원</a></li><li><a href="#" data-soon>인력 · 교육 지원</a></li><li><a href="#" data-soon>창업 · 입주 지원</a></li><li><a href="#" data-soon>맞춤 지원사업 찾기</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>기업지원팀 033-912-4520</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_3">사업공고</button><div class="sub_menu" id="sub_3" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>공고 목록</a></li><li><a href="#" data-soon>선정 결과</a></li><li><a href="#" data-soon>사업 설명회</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>기업지원팀 033-912-4521</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_4">교육 · 행사</button><div class="sub_menu" id="sub_4" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>교육 신청</a></li><li><a href="#" data-soon>행사 일정</a></li><li><a href="#" data-soon>신청 확인 · 취소</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>인재육성팀 033-912-4530</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_5">입주기업</button><div class="sub_menu" id="sub_5" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>입주 안내</a></li><li><a href="#" data-soon>입주기업 소개</a></li><li><a href="#" data-soon>공간 · 장비 예약</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>창업보육팀 033-912-4540</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_6">알림마당</button><div class="sub_menu" id="sub_6" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>보도자료</a></li><li><a href="#" data-soon>자료실</a></li><li><a href="#" data-soon>자주 묻는 질문</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>대외협력팀 033-912-4550</p></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_7">마이페이지</button><div class="sub_menu" id="sub_7" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>신청 내역</a></li><li><a href="#" data-soon>기업 정보 관리</a></li><li><a href="#" data-soon>회원정보 수정</a></li></ul><p class="sub_menu_foot"><i class="icon-phone" aria-hidden="true"></i>회원 문의 033-912-4500</p></div></li>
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
			<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_18/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_18/logo_mark.svg" alt="" width="40" height="40"><strong>동해산업진흥원</strong><span class="sr_only">홈</span></a>
			<button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기"><i class="icon-x" aria-hidden="true"></i></button>
		</div>
		<form class="all_search" action="#" data-soon role="search">
			<label for="all_q" class="sr_only">통합검색</label>
			<input type="search" id="all_q" name="q" class="form_control" placeholder="공고 · 교육 · 기업 이름으로 찾기" data-autofocus>
			<button type="submit" class="btn-icon" aria-label="검색"><i class="icon-search" aria-hidden="true"></i></button>
		</form>
		<nav class="all_menu_body" aria-label="전체 메뉴 목록">
			<section aria-labelledby="all_tit_1"><h2 id="all_tit_1"><span>01</span>진흥원 소개</h2><ul class="all_sub"><li><a href="#" data-soon>인사말</a></li><li><a href="#" data-soon>설립 목적 · 연혁</a></li><li><a href="#" data-soon>조직 · 연락처</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></section>
			<section aria-labelledby="all_tit_2"><h2 id="all_tit_2"><span>02</span>기업지원사업</h2><ul class="all_sub"><li><a href="#" data-soon>기술개발 지원</a></li><li><a href="#" data-soon>판로 · 수출 지원</a></li><li><a href="#" data-soon>인력 · 교육 지원</a></li><li><a href="#" data-soon>창업 · 입주 지원</a></li><li><a href="#" data-soon>맞춤 지원사업 찾기</a></li></ul></section>
			<section aria-labelledby="all_tit_3"><h2 id="all_tit_3"><span>03</span>사업공고</h2><ul class="all_sub"><li><a href="#" data-soon>공고 목록</a></li><li><a href="#" data-soon>선정 결과</a></li><li><a href="#" data-soon>사업 설명회</a></li></ul></section>
			<section aria-labelledby="all_tit_4"><h2 id="all_tit_4"><span>04</span>교육 · 행사</h2><ul class="all_sub"><li><a href="#" data-soon>교육 신청</a></li><li><a href="#" data-soon>행사 일정</a></li><li><a href="#" data-soon>신청 확인 · 취소</a></li></ul></section>
			<section aria-labelledby="all_tit_5"><h2 id="all_tit_5"><span>05</span>입주기업</h2><ul class="all_sub"><li><a href="#" data-soon>입주 안내</a></li><li><a href="#" data-soon>입주기업 소개</a></li><li><a href="#" data-soon>공간 · 장비 예약</a></li></ul></section>
			<section aria-labelledby="all_tit_6"><h2 id="all_tit_6"><span>06</span>알림마당</h2><ul class="all_sub"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>보도자료</a></li><li><a href="#" data-soon>자료실</a></li><li><a href="#" data-soon>자주 묻는 질문</a></li></ul></section>
			<section aria-labelledby="all_tit_7"><h2 id="all_tit_7"><span>07</span>마이페이지</h2><ul class="all_sub"><li><a href="#" data-soon>신청 내역</a></li><li><a href="#" data-soon>기업 정보 관리</a></li><li><a href="#" data-soon>회원정보 수정</a></li></ul></section>
		</nav>
		<p class="all_menu_foot"><strong>기업 지원 상담 033-912-4500</strong>평일 09:00 ~ 18:00 · 점심 12:00 ~ 13:00</p>
	</div>
</div>
