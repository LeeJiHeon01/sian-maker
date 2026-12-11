<%-- 시안 20 머리 : 화면에서 띄운 알약 한 줄(로고 · 메뉴 6 · 언어/로그인 알약 묶음 · 전체 메뉴) · 하위 메뉴 작은 판 · 전체 화면 메뉴 (tools/build_sian_20.py) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="header_row">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_20/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_20/logo_mark.svg" alt="" width="36" height="36"><strong>해솔 관광재단</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_1">재단 소개</button><div class="sub_menu" id="sub_1" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>인사말</a></li><li><a href="#" data-soon>하는 일</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_2">축제 · 행사</button><div class="sub_menu" id="sub_2" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>겨울 빛 축제</a></li><li><a href="#" data-soon>축제 달력</a></li><li><a href="#" data-soon>행사 신청</a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_3">여행 코스</button><div class="sub_menu" id="sub_3" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>반나절 코스</a></li><li><a href="#" data-soon>하루 코스</a></li><li><a href="#" data-soon>1박 2일 코스</a></li><li><a href="#" data-soon>테마 지도</a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_4">체험 · 예약</button><div class="sub_menu" id="sub_4" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>체험 예약</a></li><li><a href="#" data-soon>해솔 나이트 패스</a></li><li><a href="#" data-soon>예약 확인 · 취소</a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_5">관광 안내</button><div class="sub_menu" id="sub_5" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>관광 안내소</a></li><li><a href="#" data-soon>교통 · 주차</a></li><li><a href="#" data-soon>외국어 안내</a></li></ul></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_6">알림</button><div class="sub_menu" id="sub_6" hidden><ul class="sub_menu_list"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>보도자료</a></li><li><a href="#" data-soon>여행 후기</a></li></ul></div></li>
			</ul>
		</nav>
		<div class="util_pill"><a href="#" data-soon lang="en">EN</a><a href="#" data-soon>로그인</a></div>
		<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i></button>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_top">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_20/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_20/logo_mark.svg" alt="" width="36" height="36"><strong>해솔 관광재단</strong><span class="sr_only">홈</span></a>
		<button type="button" class="all_close_btn" data-all-menu-close aria-label="전체 메뉴 닫기"><i class="icon-x" aria-hidden="true"></i></button>
	</div>
	<nav class="all_menu_body" aria-label="전체 메뉴 목록">
			<section aria-labelledby="all_tit_1"><h2 id="all_tit_1">재단 소개</h2><ul class="all_sub"><li><a href="#" data-soon>인사말</a></li><li><a href="#" data-soon>하는 일</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></section>
			<section aria-labelledby="all_tit_2"><h2 id="all_tit_2">축제 · 행사</h2><ul class="all_sub"><li><a href="#" data-soon>겨울 빛 축제</a></li><li><a href="#" data-soon>축제 달력</a></li><li><a href="#" data-soon>행사 신청</a></li></ul></section>
			<section aria-labelledby="all_tit_3"><h2 id="all_tit_3">여행 코스</h2><ul class="all_sub"><li><a href="#" data-soon>반나절 코스</a></li><li><a href="#" data-soon>하루 코스</a></li><li><a href="#" data-soon>1박 2일 코스</a></li><li><a href="#" data-soon>테마 지도</a></li></ul></section>
			<section aria-labelledby="all_tit_4"><h2 id="all_tit_4">체험 · 예약</h2><ul class="all_sub"><li><a href="#" data-soon>체험 예약</a></li><li><a href="#" data-soon>해솔 나이트 패스</a></li><li><a href="#" data-soon>예약 확인 · 취소</a></li></ul></section>
			<section aria-labelledby="all_tit_5"><h2 id="all_tit_5">관광 안내</h2><ul class="all_sub"><li><a href="#" data-soon>관광 안내소</a></li><li><a href="#" data-soon>교통 · 주차</a></li><li><a href="#" data-soon>외국어 안내</a></li></ul></section>
			<section aria-labelledby="all_tit_6"><h2 id="all_tit_6">알림</h2><ul class="all_sub"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>보도자료</a></li><li><a href="#" data-soon>여행 후기</a></li></ul></section>
			<section aria-labelledby="all_tit_7"><h2 id="all_tit_7">마이페이지</h2><ul class="all_sub"><li><a href="#" data-soon>예약 내역</a></li><li><a href="#" data-soon>찜한 코스</a></li><li><a href="#" data-soon>회원정보 수정</a></li></ul></section>
	</nav>
	<p class="all_menu_foot">관광 안내 전화 000-1330-0000 · 매일 09:00 ~ 21:00 (축제 기간 22:00까지)</p>
</div>
