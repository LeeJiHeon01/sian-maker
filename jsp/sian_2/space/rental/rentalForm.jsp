<%-- 시안 2 대관 신청 : 공간 · 날짜 · 시간을 골라 대관을 신청합니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>대관 신청 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/space/rental/rentalForm.js"></script>
</head>
<body data-page="rental" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li aria-current="page">대관 신청</li></ol></nav>
				<p class="sub_cate">학습 공간</p>
				<h1 class="sub_tit">대관 신청</h1>
				<p class="sub_exp">공간 · 날짜 · 시간을 골라 대관을 신청합니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-space.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습 공간 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습 공간<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" aria-current="page">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">대관 신청<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp" data-menu="space">공간 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp" data-menu="rental">대관 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp" data-menu="rentalStatus">대관 현황</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<ol class="step_list" aria-label="진행 단계"><li aria-current="step">공간 · 날짜 · 시간</li><li>신청자 정보</li><li>확인</li></ol>
			<form id="rental_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">공간 · 날짜 · 시간 고르기</h2>
				<fieldset class="sub_sec"><legend class="semi_tit">공간</legend><div class="pick_group" id="pick_room"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">날짜 <small class="total">(오늘부터 3일 뒤 ~ 2주 안, 일요일 휴관)</small></legend><div class="pick_group" id="pick_date"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">시간</legend><div class="pick_group" id="pick_time"><p class="form_exp">공간과 날짜를 먼저 골라 주세요.</p></div></fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음<i class="icon-arrow-right" aria-hidden="true"></i></button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="rt_group">모임 이름</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="rt_group" name="group" class="form_control" required maxlength="30" placeholder="예) 열 쪽 읽기 모임"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="rt_people">인원</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><div class="input_group"><input type="number" id="rt_people" name="people" class="form_control input100" required min="3" max="120" inputmode="numeric"><span class="input_unit">명</span></div><p class="form_exp">3명 이상, 공간 정원 이내</p></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="rt_phone">연락처</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="rt_phone" name="phone" class="form_control input300" required data-check="phone" placeholder="010-0000-0000"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="rt_purpose">이용 목적</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><textarea id="rt_purpose" name="purpose" class="form_control" required minlength="10" maxlength="300" placeholder="무엇을 하는 모임인지 10자 이상 적어 주세요."></textarea></dd></dl></div>
				</div>
				<div class="sub_sec">
				<div class="policy_wrap" data-agree-wrap>
					<div class="policy_all"><span class="designChk"><input type="checkbox" id="agree_all" data-agree-all><label for="agree_all">아래 내용에 모두 동의합니다</label></span></div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_priv" name="agree_priv" required data-agree data-label="개인정보 수집 · 이용 동의"><label for="agree_priv"><span class="need">[필수]</span>개인정보 수집 · 이용 동의</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_priv_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_priv_body" hidden><div tabindex="0">수집 항목: 이름 · 휴대전화 · 이메일<br>수집 목적: 신청 확인 · 일정 안내 문자 발송<br>보유 기간: 신청한 학기가 끝나고 1년<br>동의하지 않을 수 있으며, 동의하지 않으면 신청할 수 없습니다.</div></div>
					</div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_rule" name="agree_rule" required data-agree data-label="이용 수칙 확인"><label for="agree_rule"><span class="need">[필수]</span>이용 수칙 확인</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_rule_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_rule_body" hidden><div tabindex="0">비영리 학습 모임만 쓸 수 있으며, 수칙을 어기면 이후 3개월 동안 대관을 받지 않습니다.</div></div>
					</div>
				</div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3">다음<i class="icon-arrow-right" aria-hidden="true"></i></button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">대관 신청하기</button></div></div>
			</section>
			</form>
			<section class="step_panel" id="step_done" hidden aria-labelledby="done_tit">
				<div class="done_box">
					<i class="icon-circle-check" aria-hidden="true"></i>
					<h2 id="done_tit" class="step_tit">대관 신청을 받았습니다</h2>
					<p>하루 안에 승인 문자를 보냅니다. 승인 전에는 마이페이지에서 바로 취소할 수 있습니다.</p>
					<dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
					<div class="dl_tb_group" id="done_sum"></div>
					<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/rental/myRental.jsp" class="btn btn-primary">대관 내역 보기</a><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp" class="btn btn-line-dark">대관 현황 보기</a></div></div>
				</div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
