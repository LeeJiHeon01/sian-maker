<%-- 시안 1 메인 : 달력 비주얼 → 바로가기 → 모집 중인 강좌 → 학습 공간 현황 → 공지 · 자료 → 학습자 이야기 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/main.js"></script>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner">
			<div class="visual_txt">
				<p class="visual_eyebrow">가람시 평생학습관</p>
				<h1 id="visual_tit" class="visual_tit">가람시민 누구나 수강하는<br>생활 · 직업 · 인문 강좌</h1>
				<p class="visual_exp">정규 강좌 · 원데이 특강 · 학습 공간 대관 · 학습 동아리</p>
				<form class="visual_search" role="search" action="${pageContext.request.contextPath}/jsp/sian_1/help/search/search.jsp" method="get">
					<label for="visual_q" class="sr_only">강좌 찾기</label>
					<input type="search" id="visual_q" name="q" placeholder="강좌 이름이나 분야를 입력하세요">
					<button type="submit"><i class="icon-search" aria-hidden="true"></i>찾기</button>
				</form>
				<p class="visual_notice"><span class="badge">D-27</span><span>2027년 1학기 정규 강좌 수강 신청 <strong>1월 6일(수) 오전 10시</strong> 시작</span></p>
			</div>
			<section class="visual_cal" aria-labelledby="cal_tit">
				<div class="cal_head">
					<h2 id="cal_tit">이번 주 강좌</h2>
					<p class="cal_range" id="cal_range">2026.12.7 ~ 12.13</p>
					<div class="cal_ctrl">
						<button type="button" class="btn btn-icon" id="cal_prev" aria-label="지난주 강좌 보기"><i class="icon-chevron-left" aria-hidden="true"></i></button>
						<button type="button" class="btn btn-icon" id="cal_next" aria-label="다음 주 강좌 보기"><i class="icon-chevron-right" aria-hidden="true"></i></button>
					</div>
				</div>
				<div class="cal_days" id="cal_days" role="tablist" aria-label="요일 고르기"></div>
				<div class="cal_panels" id="cal_panels"></div>
				<div class="cal_foot"><a href="${pageContext.request.contextPath}/jsp/sian_1/course/oneday/onedayList.jsp" class="link_more">원데이 특강 보기<i class="icon-arrow-right" aria-hidden="true"></i></a></div>
			</section>
		</div>
	</section>

	<section class="main_quick" aria-labelledby="quick_tit">
		<div class="inner">
			<h2 id="quick_tit" class="sr_only">자주 찾는 메뉴</h2>
			<ul class="quick_list">
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp"><i class="icon-pencil-line" aria-hidden="true"></i><span class="quick_name">수강 신청<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/oneday/onedayList.jsp"><i class="icon-calendar-days" aria-hidden="true"></i><span class="quick_name">강좌 일정<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/rental/rentalForm.jsp"><i class="icon-door-open" aria-hidden="true"></i><span class="quick_name">공간 대관<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/club/clubList.jsp"><i class="icon-users" aria-hidden="true"></i><span class="quick_name">동아리 찾기<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/course/myCourse.jsp"><i class="icon-clipboard-list" aria-hidden="true"></i><span class="quick_name">수강 내역 조회<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faq.jsp"><i class="icon-message-circle-question" aria-hidden="true"></i><span class="quick_name">자주 묻는 질문<i class="icon-arrow-right" aria-hidden="true"></i></span></a></li>
			</ul>
		</div>
	</section>

	<section class="main_course" aria-labelledby="course_tit">
		<div class="inner">
			<div class="main_top">
				<div>
					<h2 id="course_tit" class="main_tit">모집 중인 강좌</h2>
					<p class="main_exp">2027년 1학기 정규 강좌 중 지금 접수하는 과정입니다.</p>
				</div>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp" class="link_more">전체 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="course_con">
				<article class="course_pick" aria-labelledby="pick_tit" data-reveal>
					<div class="pick_dday">
						<strong><span class="sr_only">접수 마감까지 </span>D-3</strong>
						<span>12월 13일(일) 접수 마감</span>
					</div>
					<div class="pick_info">
						<p class="cate">생활 기술</p>
						<h3 id="pick_tit">생활 목공 기초 — 도마와 수납함 만들기</h3>
						<p class="pick_exp">수공구 쓰는 법부터 배워 10주 동안 도마 하나와 벽걸이 수납함 하나를 완성합니다.</p>
						<dl class="pick_dl">
							<div><dt>기간</dt><dd>2027.1.13 ~ 3.17 (10주)</dd></div>
							<div><dt>시간</dt><dd>매주 수 19:00 ~ 21:00</dd></div>
							<div><dt>장소</dt><dd>1층 공작실</dd></div>
							<div><dt>정원</dt><dd>12명 중 <em>4석 남음</em></dd></div>
							<div><dt>수강료</dt><dd>45,000원</dd></div>
							<div><dt>재료비</dt><dd>27,500원 (첫날 현장 납부)</dd></div>
						</dl>
						<div class="pick_btns">
							<a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularForm.jsp?id=c201" class="btn btn-primary">수강 신청</a>
							<a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularDetail.jsp?id=c201" class="btn btn-line-dark">강좌 안내 보기</a>
						</div>
					</div>
				</article>
				<div class="course_side">
					<h3 class="sr_only">그 밖의 모집 강좌</h3>
					<ul class="course_list" id="course_list"></ul>
				</div>
			</div>
		</div>
	</section>

	<section class="main_space" aria-labelledby="space_tit">
		<div class="inner">
			<div class="space_head">
				<h2 id="space_tit" class="main_tit">공간 현황</h2>
				<div class="space_head_txt">
					<p class="space_date">12월 10일 목요일<span>오늘 · 오후 2시 기준</span></p>
					<p class="main_exp">빈 시간을 확인하고 대관을 신청합니다. 대관은 이용일 3일 전까지 받습니다.</p>
					<a href="${pageContext.request.contextPath}/jsp/sian_1/space/rental/rentalForm.jsp" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a>
				</div>
			</div>
			<div class="space_body" data-reveal>
				<ul class="space_legend">
					<li><span class="slot able"><i class="icon-circle-check" aria-hidden="true"></i>예약 가능</span></li>
					<li><span class="slot used"><i class="icon-circle-minus" aria-hidden="true"></i>대관 중</span></li>
					<li><span class="slot class"><i class="icon-book-open" aria-hidden="true"></i>정기 강좌</span></li>
				</ul>
				<div class="space_wrap" tabindex="0" role="region" aria-label="학습 공간 시간대별 이용 현황 표, 옆으로 밀어 볼 수 있습니다">
					<table class="space_tb">
						<caption class="sr_only">12월 10일 학습 공간 시간대별 이용 현황</caption>
						<colgroup>
							<col class="width20">
							<col class="width20">
							<col class="width20">
							<col class="width20">
							<col class="width20">
						</colgroup>
						<thead>
							<tr>
								<th scope="col">공간</th>
								<th scope="col">09:00 ~ 12:00</th>
								<th scope="col">13:00 ~ 15:00</th>
								<th scope="col">15:00 ~ 18:00</th>
								<th scope="col">18:00 ~ 21:00</th>
							</tr>
						</thead>
						<tbody id="space_rows"></tbody>
					</table>
				</div>
			</div>
		</div>
	</section>

	<section class="main_news" aria-label="학습관 소식">
		<div class="inner">
			<section class="news_half news_notice" aria-labelledby="notice_tit">
				<div class="news_top">
					<h2 id="notice_tit">공지사항</h2>
					<a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp" class="link_more">더보기<span class="sr_only"> 공지사항</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</div>
				<ul class="news_list" id="notice_list"></ul>
			</section>
			<section class="news_half news_data" aria-labelledby="data_tit">
				<div class="news_top">
					<h2 id="data_tit">학습 자료실</h2>
					<a href="${pageContext.request.contextPath}/jsp/sian_1/community/archive/archiveList.jsp" class="link_more">더보기<span class="sr_only"> 학습 자료실</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</div>
				<ul class="news_list" id="data_list"></ul>
			</section>
		</div>
	</section>

	<section class="main_story" aria-labelledby="story_tit">
		<div class="inner" data-slider>
			<div class="story_head">
				<h2 id="story_tit" class="main_tit">학습자 이야기</h2>
				<p class="main_exp">수강생과 동아리 회원이 남긴 수강 후기입니다.</p>
				<div class="story_ctrl">
					<button type="button" class="btn btn-icon" data-slider-prev aria-label="이전 이야기"><i class="icon-chevron-left" aria-hidden="true"></i></button>
					<div class="story_pages" data-slider-pages></div>
					<button type="button" class="btn btn-icon" data-slider-next aria-label="다음 이야기"><i class="icon-chevron-right" aria-hidden="true"></i></button>
				</div>
			</div>
			<div class="story_body">
				<div class="swiper">
					<div class="swiper-wrapper" id="story_slides"></div>
				</div>
			</div>
		</div>
	</section>

</main>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
