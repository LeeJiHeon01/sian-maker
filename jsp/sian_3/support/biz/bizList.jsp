<%-- 시안 3 지원사업 공고 : 접수 중인 지원사업을 분야별로 찾아 신청합니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>지원사업 공고 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/support/biz/bizList.js"></script>
</head>
<body data-page="biz" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">지원사업</p>
			<h1 class="sub_tit">지원사업 공고</h1>
			<p class="sub_exp">접수 중인 지원사업을 분야별로 찾아 신청합니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업</a></li><li aria-current="page">지원사업 공고</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="지원사업 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" data-menu="biz">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp" data-menu="fund">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp" data-menu="finder">맞춤 지원 찾기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<form class="search_box" id="search_form" role="search">
				<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>
				<div class="inner_search">
					<label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="사업명 · 대상으로 찾기">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
			</form>
			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
				<label for="state_sel" class="sr_only">접수 상태</label>
				<select id="state_sel" class="form_select"><option value="">접수 상태 전체</option><option value="open">지금 신청할 수 있는 사업</option><option value="end">마감된 사업</option></select>
			</div>
			<ul class="bbs_type_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
