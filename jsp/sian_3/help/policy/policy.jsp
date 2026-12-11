<%-- 시안 3 개인정보처리방침 : 센터가 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>개인정보처리방침 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="policy" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">이용 도움</p>
			<h1 class="sub_tit">개인정보처리방침</h1>
			<p class="sub_exp">센터가 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp">이용 도움</a></li><li aria-current="page">개인정보처리방침</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="이용 도움 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="terms_con">
				<nav class="terms_toc" aria-label="목차"><strong>목차</strong><a href="#art_1">제1조 처리하는 개인정보 항목</a><a href="#art_2">제2조 처리 목적</a><a href="#art_3">제3조 보유 기간</a><a href="#art_4">제4조 제3자 제공</a><a href="#art_5">제5조 개인정보 보호 담당</a></nav>
				<div class="terms_body">
					<section id="art_1" aria-labelledby="art_t1"><h2 id="art_t1">제1조 처리하는 개인정보 항목</h2><ol class="list_st_dot"><li>회원가입: 아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일</li><li>지원사업 · 교육 신청: 상호, 사업자등록번호, 매출 증빙</li><li>상담 예약: 상담 분야, 궁금한 점</li></ol></section>
					<section id="art_2" aria-labelledby="art_t2"><h2 id="art_t2">제2조 처리 목적</h2><p>지원사업 심사 · 선정 알림, 교육 · 상담 안내, 정책자금 연결, 통계(개인을 알아볼 수 없게 바꾼 것)에만 씁니다.</p></section>
					<section id="art_3" aria-labelledby="art_t3"><h2 id="art_t3">제3조 보유 기간</h2><ol class="list_st_dot"><li>회원 정보: 탈퇴할 때까지</li><li>지원사업 서류: 지원이 끝나고 5년 (정산 감사)</li><li>상담 기록: 3년</li></ol></section>
					<section id="art_4" aria-labelledby="art_t4"><h2 id="art_t4">제4조 제3자 제공</h2><p>정책자금 상담을 원하실 때만 동의를 받아 다온시 신용보증재단에 연락처를 드립니다.</p></section>
					<section id="art_5" aria-labelledby="art_t5"><h2 id="art_t5">제5조 개인정보 보호 담당</h2><p>운영팀 정○○ · 1577-0000 · privacy@daon.example (가상)</p></section>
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
