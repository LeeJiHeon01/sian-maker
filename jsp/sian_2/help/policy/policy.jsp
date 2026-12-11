<%-- 시안 2 개인정보처리방침 : 학습관이 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>개인정보처리방침 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="policy" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp">이용 도움</a></li><li aria-current="page">개인정보처리방침</li></ol></nav>
				<p class="sub_cate">이용 도움</p>
				<h1 class="sub_tit">개인정보처리방침</h1>
				<p class="sub_exp">학습관이 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="이용 도움 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">이용 도움<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">개인정보처리방침<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul></div>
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
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong><a href="#art_1">제1조 처리하는 개인정보 항목</a><a href="#art_2">제2조 처리 목적</a><a href="#art_3">제3조 보유 기간</a><a href="#art_4">제4조 제3자 제공</a><a href="#art_5">제5조 정보주체의 권리</a><a href="#art_6">제6조 개인정보 보호 담당</a></nav>
				<div class="terms_body">
					<section id="art_1" aria-labelledby="art_t1"><h2 id="art_t1">제1조 처리하는 개인정보 항목</h2><p>학습관은 아래 항목을 처리합니다.</p><ol class="list_st_dot"><li>회원가입: 아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일</li><li>수강 신청: 감면 대상 여부, 남길 말</li><li>대관 신청: 모임 이름, 인원, 연락처, 이용 목적</li></ol></section>
					<section id="art_2" aria-labelledby="art_t2"><h2 id="art_t2">제2조 처리 목적</h2><p>회원 관리, 수강 · 대관 신청 확인과 안내 문자 발송, 수강 증명서 발급, 통계(개인을 알아볼 수 없게 바꾼 것)에만 씁니다.</p></section>
					<section id="art_3" aria-labelledby="art_t3"><h2 id="art_t3">제3조 보유 기간</h2><ol class="list_st_dot"><li>회원 정보: 탈퇴할 때까지</li><li>수강 기록: 수강이 끝나고 3년 (수강 증명서 발급)</li><li>대관 기록: 이용일부터 1년</li></ol></section>
					<section id="art_4" aria-labelledby="art_t4"><h2 id="art_t4">제4조 제3자 제공</h2><p>법령에 정한 경우가 아니면 다른 기관에 주지 않습니다.</p></section>
					<section id="art_5" aria-labelledby="art_t5"><h2 id="art_t5">제5조 정보주체의 권리</h2><p>언제든 마이페이지에서 정보를 보고 고치거나 탈퇴할 수 있습니다. 처리 정지를 원하면 개인정보 보호 담당자에게 알려 주세요.</p></section>
					<section id="art_6" aria-labelledby="art_t6"><h2 id="art_t6">제6조 개인정보 보호 담당</h2><p>운영지원팀 정○○ · 031-555-2740 · privacy@garam.example (가상)</p></section>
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
