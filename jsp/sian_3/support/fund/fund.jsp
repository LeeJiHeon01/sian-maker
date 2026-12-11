<%-- 시안 3 정책자금 안내 : 가게 사정에 맞는 정책자금 네 가지와 신청 순서입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>정책자금 안내 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="fund" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">지원사업</p>
			<h1 class="sub_tit">정책자금 안내</h1>
			<p class="sub_exp">가게 사정에 맞는 정책자금 네 가지와 신청 순서입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업</a></li><li aria-current="page">정책자금 안내</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="지원사업 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" data-menu="biz">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp" data-menu="fund">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp" data-menu="finder">맞춤 지원 찾기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<ul class="info_list">
				<li id="f1">
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_3/fund-startup.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>창업 초기 자금</strong><span>창업 3년 이내</span></div>
					<div class="info_body"><dl><div><dt>한도</dt><dd>최대 7,000만 원</dd></div><div><dt>금리 · 상환</dt><dd>연 2.0% · 2년 거치 5년 상환</dd></div></dl></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" class="btn btn-line-dark sm info_btn">상담 예약<span class="sr_only"> — 창업 초기 자금</span></a>
				</li>
				<li id="f2">
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_3/fund-stable.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>경영 안정 자금</strong><span>업력 1년 이상</span></div>
					<div class="info_body"><dl><div><dt>한도</dt><dd>최대 5,000만 원</dd></div><div><dt>금리 · 상환</dt><dd>연 2.5% · 1년 거치 4년 상환</dd></div></dl></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" class="btn btn-line-dark sm info_btn">상담 예약<span class="sr_only"> — 경영 안정 자금</span></a>
				</li>
				<li id="f3">
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_3/fund-facility.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>시설 개선 자금</strong><span>리모델링 · 장비 교체</span></div>
					<div class="info_body"><dl><div><dt>한도</dt><dd>최대 1억 원</dd></div><div><dt>금리 · 상환</dt><dd>연 2.3% · 2년 거치 6년 상환</dd></div></dl></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" class="btn btn-line-dark sm info_btn">상담 예약<span class="sr_only"> — 시설 개선 자금</span></a>
				</li>
				<li id="f4">
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_3/fund-retry.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>재도전 특별 자금</strong><span>폐업 뒤 재창업 · 업종 전환</span></div>
					<div class="info_body"><dl><div><dt>한도</dt><dd>최대 3,000만 원</dd></div><div><dt>금리 · 상환</dt><dd>연 1.8% · 2년 거치 5년 상환</dd></div></dl></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" class="btn btn-line-dark sm info_btn">상담 예약<span class="sr_only"> — 재도전 특별 자금</span></a>
				</li>
			</ul>
			<section class="sub_sec" aria-labelledby="fflow_tit">
				<h2 class="sm_tit" id="fflow_tit">자금 신청 순서</h2>
				<ol class="flow_list">
					<li><strong>센터 상담 예약</strong><span>필요한 자금 · 서류 확인</span></li>
					<li><strong>서류 준비</strong><span>사업자등록 · 매출 증빙 · 견적서</span></li>
					<li><strong>신용보증재단 심사</strong><span>2 ~ 3주</span></li>
					<li><strong>은행 대출 실행</strong><span>보증서로 대출</span></li>
				</ol>
				<div class="exp_wrap mt30"><p class="exp_txt">금리는 2026년 12월 기준이며, 보증료(연 0.5% 안팎)가 따로 붙습니다.</p></div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
