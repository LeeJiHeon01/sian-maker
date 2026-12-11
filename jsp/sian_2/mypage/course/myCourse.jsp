<%-- 시안 2 수강 내역 : 신청한 강좌와 지난 강좌를 확인하고 취소합니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>수강 내역 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/mypage/course/myCourse.js"></script>
</head>
<body data-page="myCourse" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li><li aria-current="page">수강 내역</li></ol></nav>
				<p class="sub_cate">마이페이지</p>
				<h1 class="sub_tit">수강 내역</h1>
				<p class="sub_exp">신청한 강좌와 지난 강좌를 확인하고 취소합니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="마이페이지 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">마이페이지<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp" aria-current="page">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">수강 내역<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp" data-menu="myCourse">수강 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/rental/myRental.jsp" data-menu="myRental">대관 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/info/myInfo.jsp" data-menu="myInfo">회원정보 수정</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<section class="my_summary" aria-labelledby="my_name">
				<div class="my_user"><strong id="my_name">회원</strong><span id="my_meta"></span></div>
				<dl class="my_count"><div><dt>신청한 강좌</dt><dd id="cnt_course">0</dd></div><div><dt>대관 신청</dt><dd id="cnt_rental">0</dd></div></dl>
			</section>
			<div class="bbs_top">
				<div class="cate_list" id="cate_list" role="group" aria-label="상태 고르기"></div>
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>
			<ul class="bbs_type_list" id="list" aria-live="polite"></ul>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
