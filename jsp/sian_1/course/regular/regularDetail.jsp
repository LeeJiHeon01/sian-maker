<%-- 시안 1 강좌 상세 : 강좌 시간 · 장소 · 수업 계획을 확인합니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>강좌 상세 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/course/regular/regularDetail.js"></script>
</head>
<body data-page="regular" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp">정규 강좌</a></li><li aria-current="page">강좌 상세</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate"><span>02</span>강좌 신청</p>
				<h1 class="sub_tit">강좌 상세</h1>
				<p class="sub_exp">강좌 시간 · 장소 · 수업 계획을 확인합니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="강좌 신청 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp" data-menu="regular">정규 강좌</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/oneday/onedayList.jsp" data-menu="oneday">원데이 특강</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/online/onlineList.jsp" data-menu="online">온라인 강좌</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/guide/guide.jsp" data-menu="guide">수강 신청 안내</a></li>
			</ul></div>
		</nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<article class="bbsView" id="view" aria-live="polite"></article>
			<dl class="view_paging" id="view_paging"></dl>
			<div class="btn_wrap">
				<div class="btn_left"><a href="#" class="btn btn-line-dark" id="to_list">목록</a></div>
				<div class="btn_right" id="view_btns"></div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
