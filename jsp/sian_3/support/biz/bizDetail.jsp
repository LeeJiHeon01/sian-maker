<%-- 시안 3 공고 보기 : 지원 내용 · 대상 · 서류 · 절차를 확인합니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>공고 보기 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/support/biz/bizDetail.js"></script>
</head>
<body data-page="biz" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">지원사업</p>
			<h1 class="sub_tit">공고 보기</h1>
			<p class="sub_exp">지원 내용 · 대상 · 서류 · 절차를 확인합니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업 공고</a></li><li aria-current="page">공고 보기</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="지원사업 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" data-menu="biz">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp" data-menu="fund">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp" data-menu="finder">맞춤 지원 찾기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<article class="bbsView" id="view" aria-live="polite"></article>
			<dl class="view_paging" id="view_paging"></dl>
			<div class="btn_wrap">
				<div class="btn_left"><a href="#" class="btn btn-line-dark" id="to_list">목록</a></div>
				<div class="btn_right" id="view_btns"></div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
