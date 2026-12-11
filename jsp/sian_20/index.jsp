<%-- 시안 20 메인 : 머리 줄(제목 + 기간) → 세로 사진 아코디언(축제 5) → 축제 달력 가로 띠 → 여행 코스 탭(사진 + 번호 들여쓰기 일정) → 체험 예약 현황(진한 띠) → 여행자 한마디(큰 인용) → 안내소 약도 → 나이트 패스 행동 띠 → 알림 카드(귀퉁이 홈) → 관련기관 알약 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_20/include/head.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_20/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_20/main.js"></script>
<title>해솔시 관광재단</title>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_20/include/header.jsp" %>
<main id="main_con" class="main_wrap">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner">
			<div class="visual_head">
				<h1 id="visual_tit">해솔시를 찾는 여행자를 위한<br>겨울 밤 축제 · 여행 코스 안내</h1>
				<p class="visual_term"><b class="txt_num">12.06 ~ 02.28</b><span>해솔 겨울 빛 축제 · 5개 행사</span></p>
			</div>
			<ul class="fest_list" data-fest-list></ul>
		</div>
	</section>

	<section class="main_calendar" aria-labelledby="cal_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="cal_tit" class="main_tit">축제 달력</h2>
				<p class="main_exp">12월부터 2월까지 어느 날 무엇이 열리는지 한 줄로 봅니다.</p>
			</div>
			<div class="cal_wrap">
				<ol class="cal_months" aria-hidden="true"><li>12월</li><li>1월</li><li>2월</li></ol>
				<ul class="cal_rows" data-cal-list></ul>
			</div>
		</div>
	</section>

	<section class="main_course" aria-labelledby="course_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="course_tit" class="main_tit">여행 코스</h2>
				<p class="main_exp">머무는 시간에 맞춰 시각 · 장소 · 할 일을 순서대로 안내합니다.</p>
			</div>
			<div class="course_tabs" role="tablist" aria-label="여행 시간" data-course-tabs>
				<button type="button" role="tab" id="ct_half" aria-controls="cp_half" aria-selected="true">반나절</button>
				<button type="button" role="tab" id="ct_day" aria-controls="cp_day" aria-selected="false" tabindex="-1">하루</button>
				<button type="button" role="tab" id="ct_stay" aria-controls="cp_stay" aria-selected="false" tabindex="-1">1박 2일</button>
			</div>
			<div role="tabpanel" id="cp_half" aria-labelledby="ct_half" data-state="open" data-course="half"></div>
			<div role="tabpanel" id="cp_day" aria-labelledby="ct_day" hidden data-course="day"></div>
			<div role="tabpanel" id="cp_stay" aria-labelledby="ct_stay" hidden data-course="stay"></div>
		</div>
	</section>

	<section class="main_exp_rsv" aria-labelledby="rsv_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="rsv_tit" class="main_tit">체험 예약 현황</h2>
				<p class="main_exp">남은 자리를 보고 바로 예약합니다. 12월 12일 14:00 기준</p>
			</div>
			<div class="rsv_tb" tabindex="0" role="region" aria-label="체험 예약 현황 표">
				<table class="tb_normal">
					<caption class="sr_only">체험 예약 현황 : 체험, 일시, 남은 자리, 요금, 예약</caption>
					<colgroup><col class="width25"><col class="width25"><col class="width25"><col class="width10"><col></colgroup>
					<thead><tr><th scope="col">체험</th><th scope="col">일시</th><th scope="col">남은 자리</th><th scope="col">요금</th><th scope="col">예약</th></tr></thead>
					<tbody data-rsv-list></tbody>
				</table>
			</div>
		</div>
	</section>

	<section class="main_review" aria-labelledby="review_tit">
		<div class="inner review_wrap">
			<figure class="review_img"><img src="${pageContext.request.contextPath}/img/sian_20/course-lantern-street.jpg" alt="등불 아래 모인 축제 방문객" loading="lazy"></figure>
			<div class="review_txt">
				<h2 id="review_tit" class="sr_only">여행자 한마디</h2>
				<blockquote data-review></blockquote>
				<a href="#" class="link_more" data-soon>여행 후기 더 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
		</div>
	</section>

	<section class="main_center" aria-labelledby="center_tit">
		<div class="inner center_wrap">
			<div class="center_map"><img src="${pageContext.request.contextPath}/img/sian_20/map_course.svg" alt="해솔역 관광 안내소에서 바닷길 야시장, 등대 언덕, 솔빛 항구로 이어지는 약도" width="600" height="420"></div>
			<div class="center_body">
				<h2 id="center_tit" class="main_tit">관광 안내소</h2>
				<p class="main_exp">짐 보관 · 패스 판매 · 외국어 안내를 하는 곳입니다.</p>
				<ul class="center_list" data-center-list></ul>
			</div>
		</div>
	</section>

	<section class="main_pass" aria-labelledby="pass_tit">
		<div class="inner pass_wrap">
			<div>
				<h2 id="pass_tit">해솔 나이트 패스 <b class="txt_num">19,000원</b></h2>
				<p>야경 유람선 1회 · 등불 만들기 1회 · 야시장 쿠폰 3장 (5,000원권). 2월 28일까지 씁니다.</p>
			</div>
			<div class="pass_btns">
				<a href="#" class="btn btn-light" data-soon>패스 사기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="tel:00013300000" class="btn btn-line-light"><i class="icon-phone" aria-hidden="true"></i>000-1330-0000</a>
			</div>
		</div>
	</section>

	<section class="main_news" aria-labelledby="news_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="news_tit" class="main_tit">알림</h2>
				<a href="#" class="link_more" data-soon>알림 전체<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ul class="news_list" data-news-list></ul>
		</div>
	</section>
</main>

<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner">
		<h2 id="link_tit" class="link_head">공동 운영 기관</h2>
		<ul class="roll_list" data-org-list></ul>
	</div>
</section>
<%@ include file="/jsp/sian_20/include/footer.jsp" %>
</body>
</html>
