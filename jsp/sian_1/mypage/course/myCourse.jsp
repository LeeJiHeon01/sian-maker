<%-- 시안 1 수강 내역 : 신청한 강좌와 지난 강좌를 확인하고 취소합니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>수강 내역 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/mypage/course/myCourse.js"></script>
</head>
<body data-page="myCourse" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/course/myCourse.jsp">마이페이지</a></li><li aria-current="page">수강 내역</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate"><span>06</span>마이페이지</p>
				<h1 class="sub_tit">수강 내역</h1>
				<p class="sub_exp">신청한 강좌와 지난 강좌를 확인하고 취소합니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="마이페이지 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/course/myCourse.jsp" data-menu="myCourse">수강 내역</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/rental/myRental.jsp" data-menu="myRental">대관 내역</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/info/myInfo.jsp" data-menu="myInfo">회원정보 수정</a></li>
			</ul></div>
		</nav>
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
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
