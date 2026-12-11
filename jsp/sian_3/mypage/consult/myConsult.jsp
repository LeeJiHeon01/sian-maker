<%-- 시안 3 상담 예약 내역 : 예약한 상담을 확인하고 취소합니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>상담 예약 내역 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/mypage/consult/myConsult.js"></script>
</head>
<body data-page="myConsult" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">마이페이지</p>
			<h1 class="sub_tit">상담 예약 내역</h1>
			<p class="sub_exp">예약한 상담을 확인하고 취소합니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/apply/myApply.jsp">마이페이지</a></li><li aria-current="page">상담 예약 내역</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="마이페이지 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/apply/myApply.jsp" data-menu="myApply">신청 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/consult/myConsult.jsp" data-menu="myConsult">상담 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/info/myInfo.jsp" data-menu="myInfo">회원정보 수정</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<section class="my_summary" aria-labelledby="my_name">
				<div class="my_user"><strong id="my_name">회원</strong><span id="my_meta"></span></div>
				<dl class="my_count"><div><dt>지원 · 교육 신청</dt><dd id="cnt_course">0</dd></div><div><dt>상담 예약</dt><dd id="cnt_rental">0</dd></div></dl>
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
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
