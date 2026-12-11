<%-- 시안 1 정규 강좌 : 한 학기(10주 안팎) 동안 이어지는 강좌를 찾아 신청합니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>정규 강좌 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/course/regular/regularList.js"></script>
</head>
<body data-page="regular" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp">강좌 신청</a></li><li aria-current="page">정규 강좌</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate"><span>02</span>강좌 신청</p>
				<h1 class="sub_tit">정규 강좌</h1>
				<p class="sub_exp">한 학기(10주 안팎) 동안 이어지는 강좌를 찾아 신청합니다.</p>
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
			<form class="search_box" id="search_form" role="search">
				<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>
				<div class="inner_search">
					<label for="search_field" class="sr_only">검색 범위</label><select id="search_field" class="form_select"><option value="tit">강좌 이름</option><option value="teacher">강사</option></select><label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="강좌 이름 · 강사 이름으로 찾기">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
			</form>
			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
				<label for="state_sel" class="sr_only">접수 상태</label>
				<select id="state_sel" class="form_select"><option value="">접수 상태 전체</option><option value="open">지금 신청할 수 있는 강좌</option><option value="end">마감된 강좌</option></select>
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
