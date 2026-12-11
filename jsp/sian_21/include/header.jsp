<%-- 시안 21 머리 : 먹색 한 줄(붙어 따라옴 + 읽은 만큼 차오르는 빨간 선) · 설명 붙은 전체 폭 하위 메뉴 · 오른쪽 서랍 전체 메뉴 (tools/build_sian_21.py) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap">
	<div class="inner header_row">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_21/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_21/logo_mark.svg" alt="" width="36" height="36"><strong>든든세이프</strong><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_1">회사 소개</button><div class="sub_menu" id="sub_1" hidden><div class="inner"><div class="sub_menu_head"><strong>회사 소개</strong><p>1998년부터 소화기와 방염 자재를 만드는 회사입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>회사 개요</a></li><li><a href="#" data-soon>연혁</a></li><li><a href="#" data-soon>공장 · 연구소</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_2">제품</button><div class="sub_menu" id="sub_2" hidden><div class="inner"><div class="sub_menu_head"><strong>제품</strong><p>형식승인을 받은 소화기 · 방염 자재 · 유도등입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>분말 소화기</a></li><li><a href="#" data-soon>주방용 K급 소화기</a></li><li><a href="#" data-soon>방염 커튼 · 시트</a></li><li><a href="#" data-soon>비상 유도등</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_3">수량 계산</button><div class="sub_menu" id="sub_3" hidden><div class="inner"><div class="sub_menu_head"><strong>수량 계산</strong><p>건물 용도와 면적으로 필요한 소화기 수를 셉니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>소화기 수량 계산</a></li><li><a href="#" data-soon>방염 대상 확인</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_4">교육 · 점검</button><div class="sub_menu" id="sub_4" hidden><div class="inner"><div class="sub_menu_head"><strong>교육 · 점검</strong><p>관리자 소방 교육과 정기 점검을 예약합니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>소방 안전 교육</a></li><li><a href="#" data-soon>정기 점검 예약</a></li><li><a href="#" data-soon>교체 알림 신청</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_5">자료실</button><div class="sub_menu" id="sub_5" hidden><div class="inner"><div class="sub_menu_head"><strong>자료실</strong><p>카탈로그 · 시험성적서 · 형식승인서를 내려받습니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>카탈로그</a></li><li><a href="#" data-soon>시험성적서</a></li><li><a href="#" data-soon>형식승인서</a></li><li><a href="#" data-soon>사용 설명 영상</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_6">고객지원</button><div class="sub_menu" id="sub_6" hidden><div class="inner"><div class="sub_menu_head"><strong>고객지원</strong><p>견적 · A/S · 대리점 찾기 창구입니다.</p></div><ul class="sub_menu_list"><li><a href="#" data-soon>견적 문의</a></li><li><a href="#" data-soon>A/S 접수</a></li><li><a href="#" data-soon>대리점 찾기</a></li><li><a href="#" data-soon>자주 묻는 질문</a></li></ul></div></div></li>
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
			<section aria-labelledby="all_tit_1"><h2 id="all_tit_1">회사 소개</h2><ul class="all_sub"><li><a href="#" data-soon>회사 개요</a></li><li><a href="#" data-soon>연혁</a></li><li><a href="#" data-soon>공장 · 연구소</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></section>
			<section aria-labelledby="all_tit_2"><h2 id="all_tit_2">제품</h2><ul class="all_sub"><li><a href="#" data-soon>분말 소화기</a></li><li><a href="#" data-soon>주방용 K급 소화기</a></li><li><a href="#" data-soon>방염 커튼 · 시트</a></li><li><a href="#" data-soon>비상 유도등</a></li></ul></section>
			<section aria-labelledby="all_tit_3"><h2 id="all_tit_3">수량 계산</h2><ul class="all_sub"><li><a href="#" data-soon>소화기 수량 계산</a></li><li><a href="#" data-soon>방염 대상 확인</a></li></ul></section>
			<section aria-labelledby="all_tit_4"><h2 id="all_tit_4">교육 · 점검</h2><ul class="all_sub"><li><a href="#" data-soon>소방 안전 교육</a></li><li><a href="#" data-soon>정기 점검 예약</a></li><li><a href="#" data-soon>교체 알림 신청</a></li></ul></section>
			<section aria-labelledby="all_tit_5"><h2 id="all_tit_5">자료실</h2><ul class="all_sub"><li><a href="#" data-soon>카탈로그</a></li><li><a href="#" data-soon>시험성적서</a></li><li><a href="#" data-soon>형식승인서</a></li><li><a href="#" data-soon>사용 설명 영상</a></li></ul></section>
			<section aria-labelledby="all_tit_6"><h2 id="all_tit_6">고객지원</h2><ul class="all_sub"><li><a href="#" data-soon>견적 문의</a></li><li><a href="#" data-soon>A/S 접수</a></li><li><a href="#" data-soon>대리점 찾기</a></li><li><a href="#" data-soon>자주 묻는 질문</a></li></ul></section>
		</nav>
		<p class="all_menu_foot"><strong>A/S 접수 000-7119-0000</strong>평일 08:00 ~ 18:00 · 긴급 출동 24시간</p>
	</div>
</div>
