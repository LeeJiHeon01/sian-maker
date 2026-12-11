<%-- 시안 3 가게 찾기 지도 : 센터 지원을 받은 골목 가게를 지도에서 찾습니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>가게 찾기 지도 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/market/map/shopMap.js"></script>
</head>
<body data-page="shopMap" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">상권 정보</p>
			<h1 class="sub_tit">가게 찾기 지도</h1>
			<p class="sub_exp">센터 지원을 받은 골목 가게를 지도에서 찾습니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp">상권 정보</a></li><li aria-current="page">가게 찾기 지도</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="상권 정보 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp" data-menu="shopMap">가게 찾기 지도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp" data-menu="analysis">상권 분석</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp" data-menu="alley">골목상권 소개</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="bbs_top">
				<div class="cate_list" id="map_chips" role="group" aria-label="업종 고르기"></div>
				<p class="total">지도에 보이는 가게 <strong id="shop_count">4</strong>곳</p>
			</div>
			<div class="map_page">
				<div class="map_board" role="group" aria-label="다온시 골목 가게 지도">
					<span class="map_area a1">물빛골목</span><span class="map_area a2">다온시장 2길</span><span class="map_area a3">역전 뒷길</span>
					<span class="map_road r1"><span>장터로</span></span><span class="map_road r2"><span>물빛로</span></span><span class="map_road r3"><span>역전로</span></span>
					<span class="map_river" aria-hidden="true"></span>
					<div class="map_pins" id="map_pins"></div>
				</div>
				<ul class="shop_list" id="shop_list" aria-label="가게 목록"></ul>
			</div>
			<p class="form_exp">지도에는 센터 지원을 받은 가게만 표시합니다. 가게 정보는 사장님 동의를 받아 올렸습니다.</p>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
