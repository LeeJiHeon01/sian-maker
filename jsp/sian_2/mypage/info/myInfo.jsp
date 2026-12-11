<%-- 시안 2 회원정보 수정 : 연락처와 알림 받기를 바꾸고, 탈퇴할 수 있습니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>회원정보 수정 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/member.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/mypage/info/myInfo.js"></script>
</head>
<body data-page="myInfo" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li><li aria-current="page">회원정보 수정</li></ol></nav>
				<p class="sub_cate">마이페이지</p>
				<h1 class="sub_tit">회원정보 수정</h1>
				<p class="sub_exp">연락처와 알림 받기를 바꾸고, 탈퇴할 수 있습니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="마이페이지 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">마이페이지<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp" aria-current="page">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">회원정보 수정<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp" data-menu="myCourse">수강 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/rental/myRental.jsp" data-menu="myRental">대관 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/info/myInfo.jsp" data-menu="myInfo">회원정보 수정</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<section class="step_panel" id="step_1" aria-labelledby="pw_tit">
				<div class="member_box">
					<div class="member_head"><h2 id="pw_tit" class="step_tit">비밀번호 다시 확인</h2><p>회원 정보를 지키려고 비밀번호를 한 번 더 확인합니다.</p></div>
					<form id="pw_form" class="member_form" novalidate>
						<div class="form_group"><label for="re_pw" class="form_label">비밀번호</label><div class="pw_field"><input type="password" id="re_pw" class="form_control" required minlength="8" autocomplete="current-password"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false"><i class="icon-eye" aria-hidden="true"></i></button></div><p class="caps_msg" hidden><i class="icon-circle-alert" aria-hidden="true"></i>Caps Lock이 켜져 있습니다.</p></div>
						<button type="submit" class="btn btn-primary btn_submit">확인</button>
						<p class="demo_note">시안에서는 8자 이상이면 통과합니다.</p>
					</form>
				</div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="info_tit">
				<h2 id="info_tit" class="step_tit">회원 정보</h2>
				<form id="info_form" novalidate>
					<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt>아이디</dt><dd><span id="mi_id"></span></dd></dl><dl class="dl_tb dl_tb_twin"><dt>가입일</dt><dd><span id="mi_join"></span></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="mi_name">이름</label><small>바꾸려면 안내데스크로</small></dt><dd><input type="text" id="mi_name" class="form_control input300" readonly></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="mi_phone">휴대전화</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="mi_phone" name="phone" class="form_control input300" required data-check="phone"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="mi_email">이메일</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="email" id="mi_email" name="email" class="form_control" required data-check="email"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt>알림 받기</dt><dd><span class="designChk"><input type="checkbox" id="mi_sms" checked><label for="mi_sms">문자</label></span><span class="designChk"><input type="checkbox" id="mi_mail"><label for="mi_mail">이메일</label></span></dd></dl></div>
					</div>
					<div class="btn_wrap"><div class="btn_right"><button type="submit" class="btn btn-primary">저장</button></div></div>
				</form>
				<section class="leave_box" aria-labelledby="leave_tit">
					<div><strong id="leave_tit">회원 탈퇴</strong><p>탈퇴하면 수강 · 대관 내역과 수강 증명서를 다시 볼 수 없습니다. 진행 중인 강좌가 있으면 먼저 취소해 주세요.</p></div>
					<button type="button" class="btn btn-danger" id="leave_btn">탈퇴하기</button>
				</section>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
