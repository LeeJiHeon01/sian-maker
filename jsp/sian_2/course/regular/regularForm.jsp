<%-- 시안 2 수강 신청 : 세 단계로 신청하고 신청번호를 받습니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>수강 신청 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/course/regular/regularForm.js"></script>
</head>
<body data-page="regular" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">정규 강좌</a></li><li aria-current="page">수강 신청</li></ol></nav>
				<p class="sub_cate">강좌 신청</p>
				<h1 class="sub_tit">수강 신청</h1>
				<p class="sub_exp">세 단계로 신청하고 신청번호를 받습니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-course.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="강좌 신청 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">강좌 신청<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" aria-current="page">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">정규 강좌<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" data-menu="regular">정규 강좌</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/oneday/onedayList.jsp" data-menu="oneday">원데이 특강</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/online/onlineList.jsp" data-menu="online">온라인 강좌</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/guide/guide.jsp" data-menu="guide">수강 신청 안내</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<ol class="step_list" aria-label="진행 단계"><li aria-current="step">강좌 확인 · 동의</li><li>신청자 정보</li><li>확인</li></ol>
			<form id="apply_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">강좌 확인 · 동의</h2>
				<div class="dl_tb_group" id="course_sum"></div>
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
							<span class="designChk"><input type="checkbox" id="agree_refund" name="agree_refund" required data-agree data-label="환불 기준 확인"><label for="agree_refund"><span class="need">[필수]</span>환불 기준 확인</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_refund_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_refund_body" hidden><div tabindex="0">개강 전 취소: 전액 / 1/3 지나기 전: 2/3 / 1/2 지나기 전: 1/2 / 그 뒤: 환불 없음. 재료비는 첫날 재료를 받은 뒤에는 돌려 드리지 않습니다.</div></div>
					</div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_sms" name="agree_sms" data-agree data-label="강좌 소식 문자 받기"><label for="agree_sms"><span class="need opt">[선택]</span>강좌 소식 문자 받기</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_sms_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_sms_body" hidden><div tabindex="0">새 학기 강좌 안내와 마감 임박 알림을 문자로 보냅니다. 언제든 마이페이지에서 끌 수 있습니다.</div></div>
					</div>
				</div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="#" class="btn btn-line-dark" id="back_detail">강좌로 돌아가기</a></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음<i class="icon-arrow-right" aria-hidden="true"></i></button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="ap_name">이름</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span><small>회원 정보에서 가져옴</small></dt><dd><input type="text" id="ap_name" name="name" class="form_control input300" readonly required></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="ap_phone">휴대전화</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="ap_phone" name="phone" class="form_control input300" required data-check="phone" autocomplete="tel" placeholder="010-0000-0000"><p class="form_exp">일정이 바뀌면 이 번호로 문자를 보냅니다.</p></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="ap_email">이메일</label></dt><dd><input type="email" id="ap_email" name="email" class="form_control" data-check="email" autocomplete="email"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt>수강료 감면</dt><dd><fieldset><legend class="sr_only">수강료 감면</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="dc_0" name="discount" value="" checked><label for="dc_0">해당 없음</label></span><span class="designRadio"><input type="radio" id="dc_1" name="discount" value="65세 이상 (30%)"><label for="dc_1">만 65세 이상 (30%)</label></span><span class="designRadio"><input type="radio" id="dc_2" name="discount" value="기초생활수급자 · 차상위 (전액)"><label for="dc_2">기초생활수급자 · 차상위 (전액)</label></span><span class="designRadio"><input type="radio" id="dc_3" name="discount" value="장애인 · 국가유공자 (50%)"><label for="dc_3">장애인 · 국가유공자 (50%)</label></span></div><p class="form_exp">증빙 서류는 첫 수업 전까지 안내데스크에 내 주세요.</p></fieldset></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="ap_memo">남길 말</label></dt><dd><textarea id="ap_memo" name="memo" class="form_control" maxlength="300" placeholder="강사에게 미리 알릴 점이 있으면 적어 주세요. (300자 이내)"></textarea></dd></dl></div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3">다음<i class="icon-arrow-right" aria-hidden="true"></i></button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">수강 신청하기</button></div></div>
			</section>
			</form>
			<section class="step_panel" id="step_done" hidden aria-labelledby="done_tit">
				<div class="done_box">
					<i class="icon-circle-check" aria-hidden="true"></i>
					<h2 id="done_tit" class="step_tit">수강 신청을 마쳤습니다</h2>
					<p>수강료는 신청일부터 3일 안에 가상계좌로 내 주세요. 내지 않으면 자동으로 취소됩니다.</p>
					<dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
					<div class="dl_tb_group" id="done_sum"></div>
					<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp" class="btn btn-primary">수강 내역 보기</a><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" class="btn btn-line-dark">다른 강좌 보기</a></div></div>
				</div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
