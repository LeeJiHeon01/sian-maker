<%-- 시안 3 하는 일 : 센터가 하는 네 가지 일과 상담 순서입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>하는 일 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="work" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">센터 소개</p>
			<h1 class="sub_tit">하는 일</h1>
			<p class="sub_exp">센터가 하는 네 가지 일과 상담 순서입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp">센터 소개</a></li><li aria-current="page">하는 일</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="센터 소개 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/work/work.jsp" data-menu="work">하는 일</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<ol class="num_list">
				<li><b>01</b><strong>지원사업 운영</strong><p>점포 개선 · 디지털 전환 · 빈 점포 창업 등 한 해 14개 사업을 공고하고 심사합니다.</p></li>
				<li><b>02</b><strong>정책자금 연결</strong><p>신용보증재단과 함께 창업 · 경영 안정 · 시설 · 재도전 자금을 상담합니다.</p></li>
				<li><b>03</b><strong>교육 · 컨설팅</strong><p>세무 · 마케팅 · 매장 진열 교육과 1:1 컨설팅을 무료로 엽니다.</p></li>
				<li><b>04</b><strong>상권 분석</strong><p>골목 12곳의 유동인구 · 매출 · 빈 점포를 분기마다 조사해 공개합니다.</p></li>
			</ol>
			<div class="view_photo"><img src="${pageContext.request.contextPath}/img/sian_3/fund-stable.jpg" alt="카페 주인이 카운터에서 주문을 받는 모습" loading="lazy"></div>
			<section class="sub_sec" aria-labelledby="flow_tit">
				<h2 class="sm_tit" id="flow_tit">상담은 이렇게 진행합니다</h2>
				<ol class="flow_list">
					<li><strong>전화 · 온라인 예약</strong><span>1577-0000 · 1:1 컨설팅 예약</span></li>
					<li><strong>첫 상담 (1시간)</strong><span>가게 상황과 필요한 지원 확인</span></li>
					<li><strong>지원 연결</strong><span>지원사업 · 자금 · 교육 중 맞는 것</span></li>
					<li><strong>신청 · 서류</strong><span>상담사가 같이 작성</span></li>
					<li><strong>3개월 뒤 다시 상담</strong><span>달라진 점 확인</span></li>
				</ol>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
