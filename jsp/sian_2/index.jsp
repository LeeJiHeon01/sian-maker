<%-- 시안 2 메인 : 사진 탭 비주얼 → 떠오른 바로가기 → 강좌 카드 → 맞춤 찾기 → 원데이(진한 띠) → 공간 사진 → 동아리 → 현장 소식 → 알림 + 채운 판 → 오시는 길 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/main.js"></script>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner visual_board">
			<div class="visual_txt">
				<p class="visual_badge"><b>D-27</b>2027년 1학기 수강 신청 1월 6일(수) 10시</p>
				<h1 id="visual_tit" class="visual_tit">가람시민이 저녁과 주말에<br><em>배우러 오는</em> 동네 학습관</h1>
				<p class="visual_exp">정규 강좌 41개 · 원데이 특강 · 세미나실과 공작실 대관 · 학습 동아리 12곳</p>
				<div class="visual_btns">
					<a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" class="btn btn-primary">정규 강좌 보기<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark">공간 대관하기</a>
				</div>
				<div class="visual_tabs" id="visual_tabs" role="tablist" aria-label="학습관에서 할 수 있는 것">
					<button type="button" role="tab" id="vt_1" aria-controls="vp_1" aria-selected="true"><i class="icon-pencil-line" aria-hidden="true"></i>강좌</button>
					<button type="button" role="tab" id="vt_2" aria-controls="vp_2" aria-selected="false" tabindex="-1"><i class="icon-door-open" aria-hidden="true"></i>공간</button>
					<button type="button" role="tab" id="vt_3" aria-controls="vp_3" aria-selected="false" tabindex="-1"><i class="icon-users" aria-hidden="true"></i>동아리</button>
				</div>
			</div>
			<div class="visual_photo">
				<div role="tabpanel" id="vp_1" aria-labelledby="vt_1">
					<div class="visual_img"><img src="${pageContext.request.contextPath}/img/sian_2/hero-class.jpg" alt="수강생들이 긴 책상에 둘러앉아 그림을 그리는 수업 장면" width="1800" height="1200"></div>
					<div class="visual_cap"><span class="cap_num"><b>D-3</b><small>마감</small></span><span><span class="cate">생활 기술 · 1층 공작실</span><strong>생활 목공 기초 — 도마와 수납함 만들기</strong><p>매주 수 19:00 · 12명 중 4석 남음</p></span></div>
				</div>
				<div role="tabpanel" id="vp_2" aria-labelledby="vt_2" hidden>
					<div class="visual_img"><img src="${pageContext.request.contextPath}/img/sian_2/hero-library.jpg" alt="큰 유리창 앞에 책장과 둥근 탁자가 놓인 밝은 열람 공간" width="1800" height="1200" loading="lazy"></div>
					<div class="visual_cap"><span class="cap_num"><b>6</b><small>곳</small></span><span><span class="cate">학습 공간</span><strong>세미나실부터 120석 소강당까지</strong><p>이용일 3일 전까지 신청 · 등록 동아리 50% 감면</p></span></div>
				</div>
				<div role="tabpanel" id="vp_3" aria-labelledby="vt_3" hidden>
					<div class="visual_img"><img src="${pageContext.request.contextPath}/img/sian_2/hero-pottery.jpg" alt="물레 위에서 흙을 빚는 손과 도구" width="1800" height="1200" loading="lazy"></div>
					<div class="visual_cap"><span class="cap_num"><b>12</b><small>곳</small></span><span><span class="cate">학습 동아리</span><strong>배운 것을 이어 가는 수강생 모임</strong><p>12월 12일(토) 13:30 동아리 발표회 · 4층 소강당</p></span></div>
				</div>
			</div>
		</div>
	</section>

	<section class="main_quick" aria-labelledby="quick_tit">
		<div class="inner">
			<h2 id="quick_tit" class="sr_only">자주 찾는 메뉴</h2>
			<ul class="quick_list">
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp"><i class="icon-pencil-line" aria-hidden="true"></i><strong>수강 신청<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>1학기 1.6(수) 시작 · D-27</span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/oneday/onedayList.jsp"><i class="icon-calendar-days" aria-hidden="true"></i><strong>이번 달 일정<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>12월 강좌 · 행사 23건</span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp"><i class="icon-door-open" aria-hidden="true"></i><strong>공간 대관<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>오늘 빈 시간 11타임</span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp"><i class="icon-users" aria-hidden="true"></i><strong>동아리 찾기<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>회원 모집 중 6곳</span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp"><i class="icon-clipboard-list" aria-hidden="true"></i><strong>수강 내역<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>로그인 뒤 확인</span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/faq/faq.jsp"><i class="icon-message-circle-question" aria-hidden="true"></i><strong>자주 묻는 질문<i class="icon-arrow-right" aria-hidden="true"></i></strong><span>환불 · 대관 · 감면</span></a></li>
			</ul>
		</div>
	</section>

	<section class="main_course" aria-labelledby="course_tit">
		<div class="inner course_slider" data-slider data-per="3">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">2027년 1학기 정규 강좌</p>
					<h2 id="course_tit" class="main_tit">지금 신청할 수 있는 <em>정규 강좌</em></h2>
					<p class="main_exp">10주 안팎으로 이어지는 강좌입니다. 한 학기에 세 개까지 신청할 수 있습니다.</p>
				</div>
				<div class="sec_tools">
					<button type="button" class="btn btn-icon" data-slider-prev aria-label="이전 강좌"><i class="icon-arrow-left" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-slider-next aria-label="다음 강좌"><i class="icon-arrow-right" aria-hidden="true"></i></button>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" class="link_more">전체 강좌<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
				</div>
			</div>
			<div class="swiper"><div class="swiper-wrapper" id="course_slides"></div></div>
			<div class="slider_bar"><div class="slider_dots" data-slider-pages data-dot></div></div>
		</div>
	</section>

	<section class="main_finder" aria-labelledby="finder_head">
		<div class="inner">
			<div class="finder_box" data-reveal>
				<div class="finder_ask">
					<p class="sec_eyebrow">맞춤 강좌 찾기</p>
					<h2 id="finder_head" class="main_tit">어떤 때 배우고 싶으세요?</h2>
					<p class="main_exp">하나를 고르면 지금 신청할 수 있는 강좌 세 개를 골라 드립니다.</p>
					<div class="finder_pick" id="finder_pick" role="group" aria-label="나에게 맞는 조건 고르기"></div>
				</div>
				<div class="finder_result">
					<h3 id="finder_tit" aria-live="polite">추천 강좌</h3>
					<ol class="finder_list" id="finder_list"></ol>
				</div>
			</div>
		</div>
	</section>

	<section class="main_oneday" aria-labelledby="oneday_tit">
		<div class="inner oneday_con">
			<div class="oneday_head">
				<p class="sec_eyebrow">원데이 특강</p>
				<h2 id="oneday_tit" class="main_tit">하루 두 시간,<br><em>이번 달 특강</em></h2>
				<p class="main_exp">신청한 순서대로 받고, 재료비는 수강료에 들어 있습니다.</p>
				<a href="${pageContext.request.contextPath}/jsp/sian_2/course/oneday/onedayList.jsp" class="btn btn-light">특강 모두 보기<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
			</div>
			<ul class="oneday_list" id="oneday_list"></ul>
		</div>
	</section>

	<section class="main_space" aria-labelledby="space_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">학습 공간 대관</p>
					<h2 id="space_tit" class="main_tit">모임 공간, <em>오늘 비어 있는 곳</em></h2>
					<p class="main_exp">세 명 이상 비영리 학습 모임이면 빌릴 수 있습니다.</p>
				</div>
				<div class="sec_tools"><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp" class="link_more">대관 현황<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a></div>
			</div>
			<div class="space_mosaic" id="space_mosaic" data-reveal></div>
		</div>
	</section>

	<section class="main_club" aria-labelledby="club_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">학습 동아리</p>
					<h2 id="club_tit" class="main_tit">강좌가 끝나도 <em>이어지는 모임</em></h2>
					<p class="main_exp">수강생이 만든 동아리 12곳 중 다섯 곳을 소개합니다.</p>
				</div>
				<div class="sec_tools"><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp" class="link_more">동아리 모두 보기<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a></div>
			</div>
			<div class="club_con">
				<div class="club_tabs" id="club_tabs" role="tablist" aria-label="동아리 고르기" aria-orientation="vertical"></div>
				<div class="club_panels" id="club_panels"></div>
			</div>
		</div>
	</section>

	<section class="main_news" aria-labelledby="news_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">배움 이야기</p>
					<h2 id="news_tit" class="main_tit">학습관 <em>현장 소식</em></h2>
					<p class="main_exp">강좌와 동아리, 행사에서 있었던 일을 전합니다.</p>
				</div>
				<div class="sec_tools"><a href="${pageContext.request.contextPath}/jsp/sian_2/club/news/clubNewsList.jsp" class="link_more">소식 모두 보기<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a></div>
			</div>
			<ul class="news_cards" id="news_cards" data-reveal></ul>
		</div>
	</section>

	<section class="main_notice" aria-labelledby="notice_head">
		<div class="inner">
			<h2 id="notice_head" class="sr_only">알림</h2>
			<div class="notice_con">
				<div class="notice_box">
					<div class="notice_top">
						<div class="notice_tabs" id="notice_tabs" role="tablist" aria-label="알림 고르기">
							<button type="button" role="tab" id="nt_1" aria-controls="np_1" aria-selected="true">공지사항</button>
							<button type="button" role="tab" id="nt_2" aria-controls="np_2" aria-selected="false" tabindex="-1">학습 자료</button>
							<button type="button" role="tab" id="nt_3" aria-controls="np_3" aria-selected="false" tabindex="-1">자주 묻는 질문</button>
						</div>
						<a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp" class="btn btn-icon" aria-label="알림 더보기"><i class="icon-plus" aria-hidden="true"></i></a>
					</div>
					<div role="tabpanel" id="np_1" aria-labelledby="nt_1"><ul class="notice_list" id="notice_list"></ul></div>
					<div role="tabpanel" id="np_2" aria-labelledby="nt_2" hidden><ul class="notice_list" id="data_list"></ul></div>
					<div role="tabpanel" id="np_3" aria-labelledby="nt_3" hidden><ul class="notice_list" id="faq_list"></ul></div>
				</div>
				<section class="apply_board" aria-labelledby="apply_tit">
					<p class="sec_eyebrow">수강 신청 일정</p>
					<p class="apply_dday">D-27</p>
					<h3 id="apply_tit">2027년 1학기 정규 강좌 수강 신청</h3>
					<dl>
						<div><dt>신청</dt><dd>1.6(수) 10:00 ~ 1.10(일) 18:00</dd></div>
						<div><dt>납부</dt><dd>신청일부터 3일 안</dd></div>
						<div><dt>개강</dt><dd>1.11(월)부터 강좌별</dd></div>
					</dl>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/course/guide/guide.jsp" class="btn btn-light">신청 안내 보기<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
				</section>
			</div>
		</div>
	</section>

	<section class="main_visit" aria-labelledby="visit_tit">
		<div class="inner visit_con">
			<div class="visit_map" role="img" aria-label="약도: 배움로와 가람천로가 만나는 곳 북쪽, 가람공원 옆에 학습관이 있습니다">
				<span class="visit_road r1"><span>배움로</span></span>
				<span class="visit_road r2"><span>가람천로</span></span>
				<span class="visit_park"><span>가람공원</span></span>
				<span class="visit_pin"><b><i class="icon-map-pin" aria-hidden="true"></i>가람시 평생학습관</b></span>
			</div>
			<div class="visit_info">
				<p class="sec_eyebrow">오시는 길</p>
				<h2 id="visit_tit" class="main_tit">가람역에서 걸어서 9분</h2>
				<dl>
					<div><dt><i class="icon-map-pin" aria-hidden="true"></i>주소</dt><dd>(12345) 가람시 배움로 48</dd></div>
					<div><dt><i class="icon-bus" aria-hidden="true"></i>버스</dt><dd>「평생학습관 · 가람천」 정류장 — 12, 31, 31-1, 740번</dd></div>
					<div><dt><i class="icon-train-front" aria-hidden="true"></i>지하철</dt><dd>가람역 2번 출구 680m</dd></div>
					<div><dt><i class="icon-car" aria-hidden="true"></i>주차</dt><dd>수강생 · 대관자 3시간 무료 (2층 공사로 12.18까지 22면)</dd></div>
				</dl>
				<a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp" class="btn btn-primary">오시는 길 자세히<span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
			</div>
		</div>
	</section>

</main>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
