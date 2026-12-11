<%-- 시안 2 학습 자료실 : 강좌 안내 책자 · 서식 · 교재를 내려받습니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>학습 자료실 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/community/archive/archiveList.js"></script>
</head>
<body data-page="archive" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li aria-current="page">학습 자료실</li></ol></nav>
				<p class="sub_cate">알림 마당</p>
				<h1 class="sub_tit">학습 자료실</h1>
				<p class="sub_exp">강좌 안내 책자 · 서식 · 교재를 내려받습니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-community.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="알림 마당 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">알림 마당<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp" aria-current="page">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">학습 자료실<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp" data-menu="notice">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/archive/archiveList.jsp" data-menu="archive">학습 자료실</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기</a></li></ul></div>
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
					<input type="search" id="search_q" name="q" class="form_control" placeholder="자료 이름으로 찾기">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
			</form>
			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>
			<ul class="bbs_type_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
