<%-- 시안 1 통합검색 : 강좌 · 공지 · 자료 · 자주 묻는 질문을 한 번에 찾습니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>통합검색 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/help/search/search.js"></script>
</head>
<body data-page="search" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/search.jsp">이용 도움</a></li><li aria-current="page">통합검색</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate">이용 도움</p>
				<h1 class="sub_tit">통합검색</h1>
				<p class="sub_exp">강좌 · 공지 · 자료 · 자주 묻는 질문을 한 번에 찾습니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="이용 도움 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/search.jsp" data-menu="search">통합검색</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/terms/terms.jsp" data-menu="terms">이용약관</a></li>
			</ul></div>
		</nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<form class="search_box" id="search_form" role="search">
				<div class="inner_search">
					<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="강좌 · 공지 · 자료 · 질문을 한 번에 찾기">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
				<div class="cate_list" id="popular" aria-label="많이 찾는 말"></div>
			</form>
			<p class="total" id="search_sum" aria-live="polite"></p>
			<div id="search_result"></div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
