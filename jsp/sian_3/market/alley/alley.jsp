<%-- 시안 3 골목상권 소개 : 다온시 대표 골목 세 곳을 소개합니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>골목상권 소개 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="alley" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">상권 정보</p>
			<h1 class="sub_tit">골목상권 소개</h1>
			<p class="sub_exp">다온시 대표 골목 세 곳을 소개합니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp">상권 정보</a></li><li aria-current="page">골목상권 소개</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="상권 정보 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp" data-menu="shopMap">가게 찾기 지도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp" data-menu="analysis">상권 분석</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp" data-menu="alley">골목상권 소개</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<ul class="alley_list">
				<li><div class="alley_img"><img src="${pageContext.request.contextPath}/img/sian_3/alley-market.jpg" alt="" loading="lazy"></div>
					<div class="alley_txt"><span class="alley_no">01</span><h2>다온시장 2길</h2><p>1974년에 생긴 전통시장 골목입니다. 2026년 아케이드 보수 뒤 주말 손님이 늘었습니다.</p>
					<dl><div><dt>가게</dt><dd>86곳</dd></div><div><dt>오가는 사람</dt><dd>하루 6,400명</dd></div><div><dt>빈 점포</dt><dd>4.6%</dd></div></dl>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp?tab=0" class="link_more">다온시장 2길 상권 분석<i class="icon-arrow-right" aria-hidden="true"></i></a></div></li>
				<li><div class="alley_img"><img src="${pageContext.request.contextPath}/img/sian_3/alley-food.jpg" alt="" loading="lazy"></div>
					<div class="alley_txt"><span class="alley_no">02</span><h2>물빛골목</h2><p>하천을 따라 꽃집 · 빵집 · 공방이 모인 골목입니다. 매달 둘째 토요일 골목 장터가 열립니다.</p>
					<dl><div><dt>가게</dt><dd>41곳</dd></div><div><dt>오가는 사람</dt><dd>하루 2,150명</dd></div><div><dt>빈 점포</dt><dd>9.8%</dd></div></dl>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp?tab=1" class="link_more">물빛골목 상권 분석<i class="icon-arrow-right" aria-hidden="true"></i></a></div></li>
				<li><div class="alley_img"><img src="${pageContext.request.contextPath}/img/sian_3/alley-shops.jpg" alt="" loading="lazy"></div>
					<div class="alley_txt"><span class="alley_no">03</span><h2>역전 뒷길</h2><p>다온역 뒤 오래된 상가 거리입니다. 빈 점포 청년 창업 지원으로 1년 사이 가게 7곳이 새로 열었습니다.</p>
					<dl><div><dt>가게</dt><dd>53곳</dd></div><div><dt>오가는 사람</dt><dd>하루 8,900명</dd></div><div><dt>빈 점포</dt><dd>12.1%</dd></div></dl>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp?tab=2" class="link_more">역전 뒷길 상권 분석<i class="icon-arrow-right" aria-hidden="true"></i></a></div></li>
			</ul>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
