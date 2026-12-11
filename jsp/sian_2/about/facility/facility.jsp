<%-- 시안 2 시설 안내 : 층마다 어떤 공간이 있는지 도면과 표로 봅니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>시설 안내 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/about/facility/facility.js"></script>
</head>
<body data-page="facility" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li aria-current="page">시설 안내</li></ol></nav>
				<p class="sub_cate">학습관 소개</p>
				<h1 class="sub_tit">시설 안내</h1>
				<p class="sub_exp">층마다 어떤 공간이 있는지 도면과 표로 봅니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-about.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습관 소개 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습관 소개<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" aria-current="page">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">시설 안내<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp" data-menu="greeting">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/history/history.jsp" data-menu="history">연혁</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/facility/facility.jsp" data-menu="facility">시설 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp" data-menu="location">오시는 길</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="floor_tab" role="tablist" aria-label="층 고르기" id="floor_tab"><button type="button" role="tab" id="ft_4" aria-controls="fp_4" aria-selected="true" data-tab="4">4층</button><button type="button" role="tab" id="ft_3" aria-controls="fp_3" aria-selected="false" tabindex="-1" data-tab="3">3층</button><button type="button" role="tab" id="ft_2" aria-controls="fp_2" aria-selected="false" tabindex="-1" data-tab="2">2층</button><button type="button" role="tab" id="ft_1" aria-controls="fp_1" aria-selected="false" tabindex="-1" data-tab="1">1층</button></div>
			<div role="tabpanel" id="fp_4" aria-labelledby="ft_4" tabindex="0">
				<div class="floor_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-hall.jpg" alt="" loading="lazy"></div>
				<div class="floor_con">
					<div class="floor_map" role="img" aria-label="4층 도면: 소강당, 준비실"><div class="floor_room key wide"><strong>소강당</strong>120석 · 무대 · 음향</div><div class="floor_room"><strong>준비실</strong></div><div class="floor_room core"><strong>계단 · 승강기</strong></div></div>
					<div class="floor_info">
						<h2 class="sm_tit">4층 공간</h2>
						<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">4층 공간 목록</caption><colgroup><col class="width30"><col class="width20"><col></colgroup>
							<thead><tr><th scope="col">공간</th><th scope="col">규모</th><th scope="col">갖춘 것</th></tr></thead><tbody><tr><th scope="row">소강당</th><td class="tac">120석</td><td>무대 · 음향 · 무선 마이크 4개</td></tr></tbody></table></div>
						<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
					</div>
				</div>
			</div>
			<div role="tabpanel" id="fp_3" aria-labelledby="ft_3" tabindex="0" hidden>
				<div class="floor_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-lab.jpg" alt="" loading="lazy"></div>
				<div class="floor_con">
					<div class="floor_map" role="img" aria-label="3층 도면: 디지털 학습실, 동아리방 A, 동아리방 B"><div class="floor_room key"><strong>디지털 학습실</strong>PC 20대</div><div class="floor_room"><strong>동아리방 A</strong>8석</div><div class="floor_room"><strong>동아리방 B</strong>10석</div><div class="floor_room core"><strong>계단 · 승강기</strong></div></div>
					<div class="floor_info">
						<h2 class="sm_tit">3층 공간</h2>
						<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">3층 공간 목록</caption><colgroup><col class="width30"><col class="width20"><col></colgroup>
							<thead><tr><th scope="col">공간</th><th scope="col">규모</th><th scope="col">갖춘 것</th></tr></thead><tbody><tr><th scope="row">디지털 학습실</th><td class="tac">PC 20대</td><td>프린터 · 전자칠판</td></tr><tr><th scope="row">동아리방 A · B</th><td class="tac">8석 · 10석</td><td>등록 동아리만 예약</td></tr></tbody></table></div>
						<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
					</div>
				</div>
			</div>
			<div role="tabpanel" id="fp_2" aria-labelledby="ft_2" tabindex="0" hidden>
				<div class="floor_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-seminar.jpg" alt="" loading="lazy"></div>
				<div class="floor_con">
					<div class="floor_map" role="img" aria-label="2층 도면: 세미나실 1, 세미나실 2, 학습 사무실"><div class="floor_room key"><strong>세미나실 1</strong>24석</div><div class="floor_room key"><strong>세미나실 2</strong>16석</div><div class="floor_room"><strong>학습 사무실</strong></div><div class="floor_room core"><strong>계단 · 승강기</strong></div></div>
					<div class="floor_info">
						<h2 class="sm_tit">2층 공간</h2>
						<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">2층 공간 목록</caption><colgroup><col class="width30"><col class="width20"><col></colgroup>
							<thead><tr><th scope="col">공간</th><th scope="col">규모</th><th scope="col">갖춘 것</th></tr></thead><tbody><tr><th scope="row">세미나실 1</th><td class="tac">24석</td><td>빔프로젝터 · 화이트보드</td></tr><tr><th scope="row">세미나실 2</th><td class="tac">16석</td><td>대형 모니터</td></tr><tr><th scope="row">학습 사무실</th><td class="tac">-</td><td>수강 · 동아리 상담</td></tr></tbody></table></div>
						<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
					</div>
				</div>
			</div>
			<div role="tabpanel" id="fp_1" aria-labelledby="ft_1" tabindex="0" hidden>
				<div class="floor_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-workshop.jpg" alt="" loading="lazy"></div>
				<div class="floor_con">
					<div class="floor_map" role="img" aria-label="1층 도면: 안내데스크, 공작실, 조리실습실"><div class="floor_room"><strong>안내데스크</strong></div><div class="floor_room key"><strong>공작실</strong>12석</div><div class="floor_room key"><strong>조리실습실</strong>14석</div><div class="floor_room core"><strong>계단 · 승강기</strong></div></div>
					<div class="floor_info">
						<h2 class="sm_tit">1층 공간</h2>
						<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">1층 공간 목록</caption><colgroup><col class="width30"><col class="width20"><col></colgroup>
							<thead><tr><th scope="col">공간</th><th scope="col">규모</th><th scope="col">갖춘 것</th></tr></thead><tbody><tr><th scope="row">안내데스크</th><td class="tac">-</td><td>수강료 납부 · 주차 확인</td></tr><tr><th scope="row">공작실</th><td class="tac">12석</td><td>작업대 6개 · 집진기</td></tr><tr><th scope="row">조리실습실</th><td class="tac">14석</td><td>조리대 7개 · 오븐 2대</td></tr></tbody></table></div>
						<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
					</div>
				</div>
			</div>
			<section class="sub_sec" aria-labelledby="use_tit">
				<h2 class="sm_tit" id="use_tit">이용 시간</h2>
				<div class="exp_wrap"><p class="exp_txt mark">평일 09:00 ~ 22:00 · 토 09:00 ~ 18:00 · 일요일과 공휴일 휴관</p><p class="exp_txt">승강기는 1 · 2호기 두 대, 휠체어 화장실은 층마다 있습니다.</p></div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
