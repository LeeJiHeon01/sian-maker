<%-- 시안 2 대관 현황 : 날짜별로 비어 있는 시간을 확인합니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>대관 현황 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/space/status/rentalStatus.js"></script>
</head>
<body data-page="rentalStatus" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li aria-current="page">대관 현황</li></ol></nav>
				<p class="sub_cate">학습 공간</p>
				<h1 class="sub_tit">대관 현황</h1>
				<p class="sub_exp">날짜별로 비어 있는 시간을 확인합니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-space.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습 공간 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습 공간<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" aria-current="page">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">대관 현황<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" data-menu="space">공간 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" data-menu="rental">대관 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp" data-menu="rentalStatus">대관 현황</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="bbs_top">
				<div class="cate_list" id="date_chips" role="group" aria-label="날짜 고르기"></div>
				<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-dark sm">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ul class="space_legend">
				<li><span class="slot able"><i class="icon-circle-check" aria-hidden="true"></i>예약 가능</span></li>
				<li><span class="slot used"><i class="icon-circle-minus" aria-hidden="true"></i>대관 중</span></li>
				<li><span class="slot class"><i class="icon-book-open" aria-hidden="true"></i>정기 강좌</span></li>
			</ul>
			<div class="tb_wrap" tabindex="0" role="region" aria-label="공간별 시간대 현황 표, 옆으로 밀어 볼 수 있습니다">
				<table class="tb_normal min768">
					<caption class="sr_only" id="status_cap">공간별 시간대 이용 현황</caption>
					<colgroup><col class="width20"><col class="width20"><col class="width20"><col class="width20"><col class="width20"></colgroup>
					<thead><tr><th scope="col">공간</th><th scope="col">09:00 ~ 12:00</th><th scope="col">13:00 ~ 15:00</th><th scope="col">15:00 ~ 18:00</th><th scope="col">18:00 ~ 21:00</th></tr></thead>
					<tbody id="status_rows" aria-live="polite"></tbody>
				</table>
			</div>
			<p class="form_exp">현황은 10분마다 바뀝니다. 지금 보고 있는 화면은 시안용 가상 현황입니다.</p>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
