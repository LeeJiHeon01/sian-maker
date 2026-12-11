<%-- 시안 19 머리 : 위 얇은 초록 띠(대학 홈 · 연구지원시스템 · English) + 붙어 따라오는 흰 메뉴 줄 · 하위 메뉴는 아래 가로 띠 · 전체 메뉴는 위에서 내려오는 시트 (tools/build_sian_19.py) --%>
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
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_19/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_19/logo_mark.svg" alt="" width="34" height="40"><span><small>가온대학교</small><strong>산학협력단</strong></span><span class="sr_only">홈</span></a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_1">산학협력단 소개</button><div class="sub_menu" id="sub_1" hidden><div class="inner"><strong>산학협력단 소개</strong><ul class="sub_menu_list"><li><a href="#" data-soon>단장 인사말</a></li><li><a href="#" data-soon>조직 · 담당자</a></li><li><a href="#" data-soon>규정 · 서식</a></li><li><a href="#" data-soon>찾아오는 길</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_2">기술이전 · 사업화</button><div class="sub_menu" id="sub_2" hidden><div class="inner"><strong>기술이전 · 사업화</strong><ul class="sub_menu_list"><li><a href="#" data-soon>이전 가능 기술</a></li><li><a href="#" data-soon>기술이전 절차</a></li><li><a href="#" data-soon>기술 상담 신청</a></li><li><a href="#" data-soon>사업화 성공 사례</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_3">연구지원</button><div class="sub_menu" id="sub_3" hidden><div class="inner"><strong>연구지원</strong><ul class="sub_menu_list"><li><a href="#" data-soon>연구비 관리</a></li><li><a href="#" data-soon>연구윤리 · 보안</a></li><li><a href="#" data-soon>공동기기 예약</a></li><li><a href="#" data-soon>연구 성과 보고</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_4">기업협력</button><div class="sub_menu" id="sub_4" hidden><div class="inner"><strong>기업협력</strong><ul class="sub_menu_list"><li><a href="#" data-soon>가족회사 가입</a></li><li><a href="#" data-soon>공동연구 제안</a></li><li><a href="#" data-soon>현장실습 · 인턴십</a></li><li><a href="#" data-soon>기업 애로 기술 지도</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_5">창업지원</button><div class="sub_menu" id="sub_5" hidden><div class="inner"><strong>창업지원</strong><ul class="sub_menu_list"><li><a href="#" data-soon>교원 · 학생 창업</a></li><li><a href="#" data-soon>창업보육실 입주</a></li><li><a href="#" data-soon>시제품 제작실</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_6">알림</button><div class="sub_menu" id="sub_6" hidden><div class="inner"><strong>알림</strong><ul class="sub_menu_list"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>산학 공고</a></li><li><a href="#" data-soon>연구 성과 소식</a></li><li><a href="#" data-soon>자료실</a></li></ul></div></div></li>
				<li><button type="button" class="gnb_btn" data-gnb-btn aria-expanded="false" aria-controls="sub_7">마이페이지</button><div class="sub_menu" id="sub_7" hidden><div class="inner"><strong>마이페이지</strong><ul class="sub_menu_list"><li><a href="#" data-soon>신청 내역</a></li><li><a href="#" data-soon>가족회사 정보</a></li><li><a href="#" data-soon>회원정보 수정</a></li></ul></div></div></li>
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
				<section aria-labelledby="all_tit_1"><h2 id="all_tit_1">산학협력단 소개</h2><ul class="all_sub"><li><a href="#" data-soon>단장 인사말</a></li><li><a href="#" data-soon>조직 · 담당자</a></li><li><a href="#" data-soon>규정 · 서식</a></li><li><a href="#" data-soon>찾아오는 길</a></li></ul></section>
				<section aria-labelledby="all_tit_2"><h2 id="all_tit_2">기술이전 · 사업화</h2><ul class="all_sub"><li><a href="#" data-soon>이전 가능 기술</a></li><li><a href="#" data-soon>기술이전 절차</a></li><li><a href="#" data-soon>기술 상담 신청</a></li><li><a href="#" data-soon>사업화 성공 사례</a></li></ul></section>
				<section aria-labelledby="all_tit_3"><h2 id="all_tit_3">연구지원</h2><ul class="all_sub"><li><a href="#" data-soon>연구비 관리</a></li><li><a href="#" data-soon>연구윤리 · 보안</a></li><li><a href="#" data-soon>공동기기 예약</a></li><li><a href="#" data-soon>연구 성과 보고</a></li></ul></section>
				<section aria-labelledby="all_tit_4"><h2 id="all_tit_4">기업협력</h2><ul class="all_sub"><li><a href="#" data-soon>가족회사 가입</a></li><li><a href="#" data-soon>공동연구 제안</a></li><li><a href="#" data-soon>현장실습 · 인턴십</a></li><li><a href="#" data-soon>기업 애로 기술 지도</a></li></ul></section>
				<section aria-labelledby="all_tit_5"><h2 id="all_tit_5">창업지원</h2><ul class="all_sub"><li><a href="#" data-soon>교원 · 학생 창업</a></li><li><a href="#" data-soon>창업보육실 입주</a></li><li><a href="#" data-soon>시제품 제작실</a></li></ul></section>
				<section aria-labelledby="all_tit_6"><h2 id="all_tit_6">알림</h2><ul class="all_sub"><li><a href="#" data-soon>공지사항</a></li><li><a href="#" data-soon>산학 공고</a></li><li><a href="#" data-soon>연구 성과 소식</a></li><li><a href="#" data-soon>자료실</a></li></ul></section>
				<section aria-labelledby="all_tit_7"><h2 id="all_tit_7">마이페이지</h2><ul class="all_sub"><li><a href="#" data-soon>신청 내역</a></li><li><a href="#" data-soon>가족회사 정보</a></li><li><a href="#" data-soon>회원정보 수정</a></li></ul></section>
			</nav>
		</div>
	</div>
</div>
