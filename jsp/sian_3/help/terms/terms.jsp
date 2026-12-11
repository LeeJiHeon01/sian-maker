<%-- 시안 3 이용약관 : 누리집 이용 조건과 절차입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>이용약관 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="terms" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">이용 도움</p>
			<h1 class="sub_tit">이용약관</h1>
			<p class="sub_exp">누리집 이용 조건과 절차입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp">이용 도움</a></li><li aria-current="page">이용약관</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="이용 도움 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="terms_con">
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong><a href="#art_1">제1조 목적</a><a href="#art_2">제2조 회원가입</a><a href="#art_3">제3조 지원사업 신청</a><a href="#art_4">제4조 교육 · 상담</a><a href="#art_5">제5조 게시물</a></nav>
				<div class="terms_body">
					<section id="art_1" aria-labelledby="art_t1"><h2 id="art_t1">제1조 목적</h2><p>이 약관은 다온시 소상공인 · 상권지원센터 누리집 이용 조건과 절차를 정합니다.</p></section>
					<section id="art_2" aria-labelledby="art_t2"><h2 id="art_t2">제2조 회원가입</h2><p>사업자 본인 정보로 가입합니다. 가게가 여러 곳이면 한 아이디에 사업장을 여러 개 등록합니다.</p></section>
					<section id="art_3" aria-labelledby="art_t3"><h2 id="art_t3">제3조 지원사업 신청</h2><p>신청 내용이 사실과 다르면 선정을 취소하고 받은 지원을 돌려받을 수 있습니다.</p></section>
					<section id="art_4" aria-labelledby="art_t4"><h2 id="art_t4">제4조 교육 · 상담</h2><p>알리지 않고 두 번 빠지면 그해 남은 교육 신청을 제한합니다.</p></section>
					<section id="art_5" aria-labelledby="art_t5"><h2 id="art_t5">제5조 게시물</h2><p>광고 · 다른 사람을 헐뜯는 글은 알리지 않고 지울 수 있습니다. 이메일 주소를 무단으로 모으는 것을 거부합니다.</p></section>
					<p class="terms_date">시행일: 2026년 3월 1일</p>
				</div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
