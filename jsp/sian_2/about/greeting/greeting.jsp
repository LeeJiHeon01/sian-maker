<%-- 시안 2 인사말 : 가람시 평생학습관이 무엇을 하려는 곳인지 말씀드립니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>인사말 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="greeting" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li aria-current="page">인사말</li></ol></nav>
				<p class="sub_cate">학습관 소개</p>
				<h1 class="sub_tit">인사말</h1>
				<p class="sub_exp">가람시 평생학습관이 무엇을 하려는 곳인지 말씀드립니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-about.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습관 소개 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습관 소개<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" aria-current="page">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">인사말<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/history/history.jsp" data-menu="history">연혁</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/facility/facility.jsp" data-menu="facility">시설 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<section class="quote_box" aria-labelledby="greet_q">
				<h2 id="greet_q" class="sr_only">관장 인사</h2>
				<i class="icon-quote" aria-hidden="true"></i>
				<blockquote><p>배우러 오는 길이 가까워야 배움이 오래 갑니다. 가람시 평생학습관은 퇴근길과 장 보러 가는 길에 들르는 동네 학습관이 되려고 합니다.</p></blockquote>
			</section>
			<div class="greet_con">
				<div>
					<p>2009년 구 가람세무서 건물을 고쳐 문을 연 학습관은 올해로 열여덟 해째 시민 강좌를 열고 있습니다. 지난해에는 강좌 186개에 시민 9,412명이 다녀갔고, 그중 절반이 평일 저녁과 주말 강좌였습니다.</p>
					<p>강좌를 마친 분들이 동아리를 만들고, 동아리 회원이 다시 강사가 되는 일이 늘고 있습니다. 그림책 할머니 · 할아버지 18명, 디지털 도우미단 7명이 그렇게 생겼습니다.</p>
				</div>
				<div>
					<p>2027년에는 공작실과 조리실습실 대관 시간을 밤 9시까지 늘리고, 어르신 디지털 강좌를 동 주민센터 네 곳으로 찾아가는 강좌로 넓힙니다. 궁금한 점과 바라는 강좌는 묻고 답하기에 남겨 주세요.</p>
					<p class="greet_sign">가람시 평생학습관장<strong>문○○</strong></p>
				</div>
			</div>
			<section class="sub_sec" aria-labelledby="goal_tit">
				<h2 class="sm_tit" id="goal_tit">운영 원칙</h2>
				<ol class="num_list">
					<li><b>01</b><strong>가까운 시간</strong><p>강좌의 절반 이상을 평일 저녁과 주말에 엽니다.</p></li>
					<li><b>02</b><strong>부담 없는 비용</strong><p>한 시간 수강료를 1,500원 안쪽으로 맞추고, 감면 대상은 절반 이하로 받습니다.</p></li>
					<li><b>03</b><strong>배운 것을 나누기</strong><p>수강생 동아리 등록과 활동비를 지원하고, 회원이 강사로 설 수 있게 돕습니다.</p></li>
				</ol>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
