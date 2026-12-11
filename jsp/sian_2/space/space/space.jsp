<%-- 시안 2 공간 안내 : 빌릴 수 있는 공간 여섯 곳과 대관료입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>공간 안내 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="space" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li aria-current="page">공간 안내</li></ol></nav>
				<p class="sub_cate">학습 공간</p>
				<h1 class="sub_tit">공간 안내</h1>
				<p class="sub_exp">빌릴 수 있는 공간 여섯 곳과 대관료입니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-space.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습 공간 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습 공간<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" aria-current="page">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">공간 안내<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" data-menu="space">공간 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" data-menu="rental">대관 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp" data-menu="rentalStatus">대관 현황</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<ul class="info_list">
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-seminar.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>세미나실 1</strong><span>2층 · 24석</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>12,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>빔프로젝터 · 화이트보드 · 노트북 연결선</dd></div></dl><p>독서 모임 · 강의 · 회의</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 세미나실 1</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-meeting.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>세미나실 2</strong><span>2층 · 16석</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>9,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>대형 모니터 · 화이트보드</dd></div></dl><p>소모임 · 스터디</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 세미나실 2</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-workshop.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>공작실</strong><span>1층 · 12석</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>15,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>작업대 6개 · 수공구 · 집진기</dd></div></dl><p>목공 · 수선 모임 (전동 공구는 강사 동반)</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 공작실</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-kitchen.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>조리실습실</strong><span>1층 · 14석</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>18,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>조리대 7개 · 오븐 2대 · 냉장고</dd></div></dl><p>요리 · 제과 모임 (재료 직접 준비)</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 조리실습실</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-lab.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>디지털 학습실</strong><span>3층 · PC 20대</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>20,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>PC 20대 · 프린터 · 전자칠판</dd></div></dl><p>컴퓨터 실습 · 디지털 교육</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 디지털 학습실</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
				<li>
					<div class="info_photo"><img src="${pageContext.request.contextPath}/img/sian_2/space-hall.jpg" alt="" loading="lazy"></div>
					<div class="info_head"><strong>소강당</strong><span>4층 · 120석</span></div>
					<div class="info_body"><dl><div><dt>대관료</dt><dd>40,000원 / 1시간</dd></div><div><dt>갖춘 것</dt><dd>무대 · 음향 · 무선 마이크 4개</dd></div></dl><p>발표회 · 공연 · 강연</p></div>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" class="btn btn-line-dark sm info_btn">대관 신청<span class="sr_only"> — 소강당</span><i class="icon-arrow-right" aria-hidden="true"></i></a>
				</li>
			</ul>
			<section class="sub_sec" aria-labelledby="rule_tit">
				<h2 class="sm_tit" id="rule_tit">이용 수칙</h2>
				<div class="exp_wrap">
					<ul class="list_st_dot">
						<li>이용일 3일 전까지 신청하고, 승인 문자를 받은 뒤 이용합니다.</li>
						<li>세 명 이상 비영리 학습 모임만 빌릴 수 있습니다. 판매 · 홍보 · 종교 · 정치 행사는 빌려 드리지 않습니다.</li>
						<li>가람시민 · 등록 동아리는 대관료의 50%를 감면합니다.</li>
						<li>쓰고 난 뒤 책상 배치를 처음처럼 돌려놓고 안내데스크에 열쇠를 반납합니다.</li>
					</ul>
				</div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
