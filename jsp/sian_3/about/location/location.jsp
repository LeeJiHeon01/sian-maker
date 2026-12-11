<%-- 시안 3 오시는 길 : 버스 · 지하철 · 주차와 찾아가는 상담 버스입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>오시는 길 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="location" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">센터 소개</p>
			<h1 class="sub_tit">오시는 길</h1>
			<p class="sub_exp">버스 · 지하철 · 주차와 찾아가는 상담 버스입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp">센터 소개</a></li><li aria-current="page">오시는 길</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="센터 소개 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/work/work.jsp" data-menu="work">하는 일</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="map_box" role="img" aria-label="약도: 장터로와 물빛로가 만나는 곳 남쪽, 다온시장 입구 옆에 센터가 있습니다">
				<span class="map_road h1"></span><span class="map_road v1"></span><span class="map_road v2"></span>
				<span class="map_label l1">장터로</span><span class="map_label l2">물빛로</span>
				<span class="map_pin"><span>다온시 소상공인 · 상권지원센터</span><i class="icon-map-pin" aria-hidden="true"></i></span>
			</div>
			<div class="addr_bar">
				<strong>(54321) 다온시 장터로 112, 3층</strong><span>대표 전화 1577-0000</span>
				<button type="button" class="btn btn-line-dark sm" data-copy-url="다온시 장터로 112 다온시 소상공인 · 상권지원센터" data-copy-msg="주소를 복사했습니다."><i class="icon-copy" aria-hidden="true"></i>주소 복사</button>
			</div>
			<div class="twin_con sub_sec">
				<section aria-labelledby="bus_tit">
					<h2 class="sm_tit" id="bus_tit">대중교통</h2>
					<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">대중교통으로 오는 길</caption><colgroup><col class="width25"><col></colgroup><tbody>
						<tr><th scope="row">버스</th><td>「다온시장 입구」 정류장 — 7, 22, 22-1, 501번</td></tr>
						<tr><th scope="row">지하철</th><td>다온역 3번 출구에서 걸어서 6분 (420m)</td></tr>
					</tbody></table></div>
				</section>
				<section aria-labelledby="park_tit">
					<h2 class="sm_tit" id="park_tit">주차 · 상담 버스</h2>
					<ul class="list_st_dot">
						<li><strong>다온시장 공영주차장 (지하 1층)</strong>상담 · 교육 참석자 2시간 무료</li>
						<li><strong>찾아가는 상담 버스</strong>매주 화 · 목 14:00 ~ 18:00, 골목 세 곳을 돕니다</li>
					</ul>
				</section>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
