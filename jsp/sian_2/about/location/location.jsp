<%-- 시안 2 오시는 길 : 버스 · 지하철 · 자가용으로 오는 길입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>오시는 길 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="location" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li aria-current="page">오시는 길</li></ol></nav>
				<p class="sub_cate">학습관 소개</p>
				<h1 class="sub_tit">오시는 길</h1>
				<p class="sub_exp">버스 · 지하철 · 자가용으로 오는 길입니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-about.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습관 소개 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습관 소개<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" aria-current="page">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">오시는 길<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/history/history.jsp" data-menu="history">연혁</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/facility/facility.jsp" data-menu="facility">시설 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="map_box" role="img" aria-label="약도: 배움로와 가람천로가 만나는 곳 북쪽에 학습관이 있습니다">
				<span class="map_road h1"></span><span class="map_road v1"></span><span class="map_road v2"></span>
				<span class="map_label l1">배움로</span><span class="map_label l2">가람천로</span>
				<span class="map_pin"><span>가람시 평생학습관</span><i class="icon-map-pin" aria-hidden="true"></i></span>
			</div>
			<div class="addr_bar">
				<strong>(12345) 가람시 배움로 48</strong><span>대표 전화 031-555-2740</span>
				<button type="button" class="btn btn-line-dark sm" data-copy-url="가람시 배움로 48 가람시 평생학습관" data-copy-msg="주소를 복사했습니다."><i class="icon-copy" aria-hidden="true"></i>주소 복사</button>
			</div>
			<div class="twin_con sub_sec">
				<section aria-labelledby="bus_tit">
					<h2 class="sm_tit" id="bus_tit">대중교통</h2>
					<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">대중교통으로 오는 길</caption><colgroup><col class="width25"><col></colgroup><tbody>
						<tr><th scope="row">시내버스</th><td>「평생학습관 · 가람천」 정류장 하차 — 12, 31, 31-1, 740번</td></tr>
						<tr><th scope="row">마을버스</th><td>「배움로 입구」 정류장 하차 — 가람 3번</td></tr>
						<tr><th scope="row">지하철</th><td>가람역 2번 출구에서 걸어서 9분 (680m)</td></tr>
					</tbody></table></div>
				</section>
				<section aria-labelledby="park_tit">
					<h2 class="sm_tit" id="park_tit">주차</h2>
					<ul class="list_st_dot">
						<li><strong>학습관 주차장 46면 (2층 공사 중, 12.18까지 1층 22면만)</strong>30분 500원, 수강생 · 대관자는 안내데스크 확인 뒤 3시간 무료</li>
						<li><strong>가람공원 공영주차장 120면</strong>걸어서 4분, 1시간 1,000원</li>
						<li><strong>장애인 주차</strong>1층 출입구 앞 4면</li>
					</ul>
				</section>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
