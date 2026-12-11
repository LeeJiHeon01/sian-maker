<%-- 시안 2 이용약관 : 누리집 이용 조건과 절차입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>이용약관 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="terms" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp">이용 도움</a></li><li aria-current="page">이용약관</li></ol></nav>
				<p class="sub_cate">이용 도움</p>
				<h1 class="sub_tit">이용약관</h1>
				<p class="sub_exp">누리집 이용 조건과 절차입니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="이용 도움 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">이용 도움<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">이용약관<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="terms_con">
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong><a href="#art_1">제1조 목적</a><a href="#art_2">제2조 회원가입</a><a href="#art_3">제3조 수강 신청</a><a href="#art_4">제4조 대관</a><a href="#art_5">제5조 게시물</a><a href="#art_6">제6조 이용 제한</a></nav>
				<div class="terms_body">
					<section id="art_1" aria-labelledby="art_t1"><h2 id="art_t1">제1조 목적</h2><p>이 약관은 가람시 평생학습관 누리집(이하 "누리집") 이용 조건과 절차를 정합니다.</p></section>
					<section id="art_2" aria-labelledby="art_t2"><h2 id="art_t2">제2조 회원가입</h2><p>본인 정보로 가입해야 합니다. 만 14세 미만은 보호자가 가입하고 자녀 정보를 넣어 신청합니다.</p></section>
					<section id="art_3" aria-labelledby="art_t3"><h2 id="art_t3">제3조 수강 신청</h2><ol class="list_st_dot"><li>정규 강좌는 한 학기에 세 개까지 신청할 수 있습니다.</li><li>신청일부터 3일 안에 수강료를 내지 않으면 취소됩니다.</li></ol></section>
					<section id="art_4" aria-labelledby="art_t4"><h2 id="art_t4">제4조 대관</h2><p>비영리 학습 모임만 빌릴 수 있으며, 수칙을 어기면 3개월 동안 대관을 받지 않습니다.</p></section>
					<section id="art_5" aria-labelledby="art_t5"><h2 id="art_t5">제5조 게시물</h2><p>다른 사람을 헐뜯거나 광고하는 글은 알리지 않고 지울 수 있습니다.</p></section>
					<section id="art_6" aria-labelledby="art_t6"><h2 id="art_t6">제6조 이용 제한</h2><p>다른 사람 정보로 가입하거나 신청한 경우 이용을 멈출 수 있습니다.</p></section>
					<p class="terms_date">시행일: 2026년 3월 1일</p>
				</div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
