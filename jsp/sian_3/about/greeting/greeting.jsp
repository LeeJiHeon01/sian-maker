<%-- 시안 3 인사말 : 센터가 무엇을 하려는 곳인지 말씀드립니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>인사말 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="greeting" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">센터 소개</p>
			<h1 class="sub_tit">인사말</h1>
			<p class="sub_exp">센터가 무엇을 하려는 곳인지 말씀드립니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp">센터 소개</a></li><li aria-current="page">인사말</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="센터 소개 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/work/work.jsp" data-menu="work">하는 일</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<section class="quote_box" aria-labelledby="greet_q">
				<h2 id="greet_q" class="sr_only">센터장 인사</h2>
				<i class="icon-quote" aria-hidden="true"></i>
				<blockquote><p>골목 가게 하나가 문을 닫으면 그 골목의 불이 하나 꺼집니다. 센터는 그 불이 오래 켜져 있도록 돈 · 배움 · 정보를 한 창구에서 드립니다.</p></blockquote>
			</section>
			<div class="view_photo"><img src="${pageContext.request.contextPath}/img/sian_3/alley-shops.jpg" alt="해 질 녘 간판이 늘어선 골목 상가 거리" loading="lazy"></div>
			<div class="greet_con sub_sec">
				<div>
					<p>2019년 다온시장 상인회 사무실 한 칸에서 시작한 센터는 지금 상담사 11명, 지원사업 14개를 운영합니다. 지난해 사장님 3,280명이 상담을 받았고, 그중 612곳이 지원사업에 선정됐습니다.</p>
					<p>신청서는 어렵고 기간은 짧습니다. 그래서 센터는 공고를 읽어 드리고, 서류를 같이 쓰고, 선정 뒤 정산까지 곁에 있으려고 합니다.</p>
				</div>
				<div>
					<p>2027년에는 찾아가는 상담 버스를 주 두 번에서 세 번으로 늘리고, 폐업을 고민하는 사장님을 위한 재기 상담을 따로 엽니다.</p>
					<p class="greet_sign">다온시 소상공인 · 상권지원센터장<strong>윤○○</strong></p>
				</div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
