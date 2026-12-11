<%-- 시안 2 자주 묻는 질문 : 수강 · 환불 · 대관 · 회원에 대해 자주 받는 질문입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>자주 묻는 질문 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/community/faq/faq.js"></script>
</head>
<body data-page="faq" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li aria-current="page">자주 묻는 질문</li></ol></nav>
				<p class="sub_cate">알림 마당</p>
				<h1 class="sub_tit">자주 묻는 질문</h1>
				<p class="sub_exp">수강 · 환불 · 대관 · 회원에 대해 자주 받는 질문입니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-community.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="알림 마당 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">알림 마당<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp" aria-current="page">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">자주 묻는 질문<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp" data-menu="notice">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/archive/archiveList.jsp" data-menu="archive">학습 자료실</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<form class="search_box" id="search_form" role="search">
				<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>
				<div class="inner_search">
					<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="궁금한 말로 찾기 (예: 환불)">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
			</form>
			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>
			<ul class="faq_list" id="list" aria-live="polite"></ul>
			<div class="exp_wrap sub_sec"><p class="exp_txt">찾는 답이 없으면 묻고 답하기에 남겨 주세요. 평일 이틀 안에 답합니다.</p></div>
			<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp" class="btn btn-dark">묻고 답하기<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
