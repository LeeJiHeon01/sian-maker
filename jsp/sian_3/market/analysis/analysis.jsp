<%-- 시안 3 상권 분석 : 골목별 가게 수 · 오가는 사람 · 매출 · 빈 점포입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>상권 분석 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/market/analysis/analysis.js"></script>
</head>
<body data-page="analysis" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">상권 정보</p>
			<h1 class="sub_tit">상권 분석</h1>
			<p class="sub_exp">골목별 가게 수 · 오가는 사람 · 매출 · 빈 점포입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp">상권 정보</a></li><li aria-current="page">상권 분석</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="상권 정보 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp" data-menu="shopMap">가게 찾기 지도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp" data-menu="analysis">상권 분석</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp" data-menu="alley">골목상권 소개</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="history_tab" role="tablist" aria-label="골목 고르기" id="alley_tabs"></div>
			<div id="alley_panels"></div>
			<p class="form_exp mt30">자료: 2026년 3분기 다온시 상권 분석 (카드 매출 · 통신 유동인구 · 현장 조사). 매출은 표본 가게의 중간값입니다.</p>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
