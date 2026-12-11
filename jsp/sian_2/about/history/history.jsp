<%-- 시안 2 연혁 : 2008년 조례 제정부터 지금까지의 걸음입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>연혁 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/about/history/history.js"></script>
</head>
<body data-page="history" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li aria-current="page">연혁</li></ol></nav>
				<p class="sub_cate">학습관 소개</p>
				<h1 class="sub_tit">연혁</h1>
				<p class="sub_exp">2008년 조례 제정부터 지금까지의 걸음입니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-about.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습관 소개 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습관 소개<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" aria-current="page">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">연혁<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/history/history.jsp" data-menu="history">연혁</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/facility/facility.jsp" data-menu="facility">시설 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<div class="history_tab" role="tablist" aria-label="연대 고르기" id="history_tab">
				<button type="button" role="tab" id="ht_2020" aria-controls="hp_2020" aria-selected="true" data-tab="2020">2020년대</button>
				<button type="button" role="tab" id="ht_2010" aria-controls="hp_2010" aria-selected="false" tabindex="-1" data-tab="2010">2010년대</button>
				<button type="button" role="tab" id="ht_2000" aria-controls="hp_2000" aria-selected="false" tabindex="-1" data-tab="2000">2000년대</button>
			</div>
			<div role="tabpanel" id="hp_2020" aria-labelledby="ht_2020" tabindex="0">
				<dl class="history_list">
					<div><dt>2026</dt><dd><ul><li><span>11월</span>평생학습 실태 조사 (시민 1,512명 응답)</li><li><span>09월</span>디지털 학습실 PC 20대 교체</li><li><span>03월</span>원데이 특강 상설 운영 시작</li></ul></dd></div>
					<div><dt>2024</dt><dd><ul><li><span>10월</span>디지털 도우미단 발족</li><li><span>05월</span>온라인 강좌 서비스 열기</li></ul></dd></div>
					<div><dt>2022</dt><dd><ul><li><span>07월</span>옥상 텃밭 열두 상자 조성</li><li><span>02월</span>공작실 집진 설비 설치</li></ul></dd></div>
					<div><dt>2020</dt><dd><ul><li><span>06월</span>비대면 강좌 첫 운영 (강좌 14개)</li></ul></dd></div>
				</dl>
			</div>
			<div role="tabpanel" id="hp_2010" aria-labelledby="ht_2010" tabindex="0" hidden>
				<dl class="history_list">
					<div><dt>2019</dt><dd><ul><li><span>04월</span>그림책 할머니 · 할아버지 양성 과정 시작</li></ul></dd></div>
					<div><dt>2017</dt><dd><ul><li><span>11월</span>4층 소강당 증축 (120석)</li><li><span>03월</span>가람 시니어 합창단 창단</li></ul></dd></div>
					<div><dt>2014</dt><dd><ul><li><span>09월</span>학습 동아리 등록 제도 시작</li></ul></dd></div>
					<div><dt>2011</dt><dd><ul><li><span>05월</span>조리실습실 열기</li></ul></dd></div>
				</dl>
			</div>
			<div role="tabpanel" id="hp_2000" aria-labelledby="ht_2000" tabindex="0" hidden>
				<dl class="history_list">
					<div><dt>2009</dt><dd><ul><li><span>10월</span>가람시 평생학습관 개관 (구 가람세무서 건물)</li><li><span>10월</span>첫 학기 강좌 22개 운영</li></ul></dd></div>
					<div><dt>2008</dt><dd><ul><li><span>12월</span>가람시 평생학습관 설치 조례 제정</li></ul></dd></div>
				</dl>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
