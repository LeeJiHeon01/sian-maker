<%-- 시안 2 수강 신청 안내 : 신청 순서와 수강료 감면, 취소 · 환불 기준입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>수강 신청 안내 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="guide" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li aria-current="page">수강 신청 안내</li></ol></nav>
				<p class="sub_cate">강좌 신청</p>
				<h1 class="sub_tit">수강 신청 안내</h1>
				<p class="sub_exp">신청 순서와 수강료 감면, 취소 · 환불 기준입니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-course.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="강좌 신청 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">강좌 신청<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" aria-current="page">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">수강 신청 안내<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" data-menu="regular">정규 강좌</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/oneday/onedayList.jsp" data-menu="oneday">원데이 특강</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/online/onlineList.jsp" data-menu="online">온라인 강좌</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/guide/guide.jsp" data-menu="guide">수강 신청 안내</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<section class="sub_sec" aria-labelledby="flow_tit">
				<h2 class="sm_tit" id="flow_tit">신청 순서</h2>
				<ol class="flow_list">
					<li><strong>회원가입 · 로그인</strong><span>본인 이름으로 가입합니다.</span></li>
					<li><strong>강좌 고르기</strong><span>한 학기 정규 강좌는 세 개까지</span></li>
					<li><strong>수강 신청</strong><span>먼저 신청한 순서, 정원이 차면 대기 접수</span></li>
					<li><strong>수강료 납부</strong><span>신청일부터 3일 안에 가상계좌로</span></li>
					<li><strong>수강 확정</strong><span>문자 안내 뒤 첫 수업</span></li>
				</ol>
			</section>
			<section class="sub_sec" aria-labelledby="fee_tit">
				<h2 class="sm_tit" id="fee_tit">수강료 감면</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">수강료 감면 대상과 비율, 증빙 서류</caption><colgroup><col class="width30"><col class="width15"><col></colgroup>
					<thead><tr><th scope="col">대상</th><th scope="col">감면</th><th scope="col">증빙 서류 (첫 수업 전까지)</th></tr></thead>
					<tbody>
						<tr><th scope="row">기초생활수급자 · 차상위계층</th><td class="tac">전액</td><td>수급자 증명서 또는 차상위계층 확인서</td></tr>
						<tr><th scope="row">장애인 · 국가유공자</th><td class="tac">50%</td><td>장애인 등록증 또는 국가유공자증 (본인)</td></tr>
						<tr><th scope="row">만 65세 이상</th><td class="tac">30%</td><td>신분증 (안내데스크에서 확인만 합니다)</td></tr>
						<tr><th scope="row">다자녀 가정 (자녀 셋 이상)</th><td class="tac">30%</td><td>가족관계증명서</td></tr>
					</tbody></table></div>
				<p class="form_exp">감면은 한 가지만 받을 수 있고, 재료비는 감면하지 않습니다.</p>
			</section>
			<section class="sub_sec" aria-labelledby="refund_tit">
				<h2 class="sm_tit" id="refund_tit">취소 · 환불 기준</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">취소 시점별 환불 금액</caption><colgroup><col class="width50"><col></colgroup>
					<thead><tr><th scope="col">취소한 때</th><th scope="col">돌려 드리는 금액</th></tr></thead>
					<tbody>
						<tr><th scope="row">개강 전</th><td class="tac">수강료 전액</td></tr>
						<tr><th scope="row">전체 회차의 1/3이 지나기 전</th><td class="tac">수강료의 2/3</td></tr>
						<tr><th scope="row">전체 회차의 1/2이 지나기 전</th><td class="tac">수강료의 1/2</td></tr>
						<tr><th scope="row">1/2이 지난 뒤</th><td class="tac">돌려 드리지 않음</td></tr>
					</tbody></table></div>
				<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" class="btn btn-primary">정규 강좌 보러 가기<i class="icon-arrow-right" aria-hidden="true"></i></a></div></div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
