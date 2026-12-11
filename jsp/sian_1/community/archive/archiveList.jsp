<%-- 시안 1 학습 자료실 : 강좌 안내 책자 · 서식 · 교재를 내려받습니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>학습 자료실 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/community/archive/archiveList.js"></script>
</head>
<body data-page="archive" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">알림 마당</a></li><li aria-current="page">학습 자료실</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate"><span>05</span>알림 마당</p>
				<h1 class="sub_tit">학습 자료실</h1>
				<p class="sub_exp">강좌 안내 책자 · 서식 · 교재를 내려받습니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="알림 마당 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp" data-menu="notice">공지사항</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/archive/archiveList.jsp" data-menu="archive">학습 자료실</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기</a></li>
			</ul></div>
		</nav>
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
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
