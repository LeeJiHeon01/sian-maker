<%-- 시안 3 맞춤 지원 찾기 : 지금 필요한 것을 고르면 맞는 지원사업 · 자금 · 교육을 골라 드립니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>맞춤 지원 찾기 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/support/finder/finder.js"></script>
</head>
<body data-page="finder" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">지원사업</p>
			<h1 class="sub_tit">맞춤 지원 찾기</h1>
			<p class="sub_exp">지금 필요한 것을 고르면 맞는 지원사업 · 자금 · 교육을 골라 드립니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업</a></li><li aria-current="page">맞춤 지원 찾기</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="지원사업 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" data-menu="biz">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp" data-menu="fund">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp" data-menu="finder">맞춤 지원 찾기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<form id="finder_form" class="finder_ask" novalidate>
				<fieldset>
					<legend class="step_tit">지금 가장 필요한 것은 무엇인가요?</legend>
					<div class="pick_group">
						<span class="pick_item"><input type="radio" id="nd_1" name="need" value="start" required data-label="필요한 것"><label for="nd_1"><b>가게를 새로 열려고 해요</b><small>창업 3년 이내</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_2" name="need" value="sales" required><label for="nd_2"><b>매출이 줄었어요</b><small>운영비 · 손님 늘리기</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_3" name="need" value="store" required><label for="nd_3"><b>가게를 고치고 싶어요</b><small>간판 · 인테리어 · 장비</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_4" name="need" value="online" required><label for="nd_4"><b>온라인으로 팔고 싶어요</b><small>배달 · 예약 · 쇼핑몰</small></label></span>
						<span class="pick_item"><input type="radio" id="nd_5" name="need" value="close" required><label for="nd_5"><b>문을 닫을까 고민돼요</b><small>폐업 · 재기</small></label></span>
					</div>
				</fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="submit" class="btn btn-primary lg"><span>맞는 지원 찾기</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button></div></div>
			</form>
			<section class="step_panel sub_sec" id="finder_result" hidden aria-live="polite"></section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
