<%-- 시안 3 1:1 컨설팅 예약 : 분야 · 날짜 · 시간을 골라 무료 상담을 예약합니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>1:1 컨설팅 예약 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/edu/consult/consultForm.js"></script>
</head>
<body data-page="consult" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">교육 · 컨설팅</p>
			<h1 class="sub_tit">1:1 컨설팅 예약</h1>
			<p class="sub_exp">분야 · 날짜 · 시간을 골라 무료 상담을 예약합니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp">교육 · 컨설팅</a></li><li aria-current="page">1:1 컨설팅 예약</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="교육 · 컨설팅 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp" data-menu="edu">경영 교육</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" data-menu="consult">1:1 컨설팅 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/guide/guide.jsp" data-menu="guide">교육 신청 안내</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<ol class="step_list" aria-label="진행 단계"><li aria-current="step">분야 · 날짜 · 시간</li><li>가게 정보</li><li>확인</li></ol>
			<form id="consult_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="c1_tit">
				<h2 id="c1_tit" class="step_tit">분야 · 날짜 · 시간 고르기</h2>
				<fieldset class="sub_sec"><legend class="semi_tit">상담 분야</legend><div class="pick_group" id="pick_field"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">날짜 <small class="total">(평일, 2주 안)</small></legend><div class="pick_group" id="pick_date"></div></fieldset>
				<fieldset class="sub_sec"><legend class="semi_tit">시간</legend><div class="pick_group" id="pick_time"><p class="form_exp">날짜를 먼저 골라 주세요.</p></div></fieldset>
				<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2"><span>다음</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="c2_tit">
				<h2 id="c2_tit" class="step_tit">가게 정보</h2>
				<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="cs_shop">상호</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="cs_shop" name="shop" class="form_control" required maxlength="30"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="cs_phone">연락처</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="cs_phone" name="phone" class="form_control" required data-check="phone"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt>상담 방식<span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><fieldset><legend class="sr_only">상담 방식</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="md_1" name="mode" value="방문 상담" checked><label for="md_1">센터 방문</label></span><span class="designRadio"><input type="radio" id="md_2" name="mode" value="전화 상담"><label for="md_2">전화</label></span><span class="designRadio"><input type="radio" id="md_3" name="mode" value="가게 방문 상담"><label for="md_3">가게로 와 주세요</label></span></div></fieldset></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="cs_memo">궁금한 점</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><textarea id="cs_memo" name="memo" class="form_control" required minlength="10" maxlength="500" placeholder="상담받고 싶은 내용을 10자 이상 적어 주세요."></textarea></dd></dl></div>
				</div>
				<div class="sub_sec">
				<div class="policy_wrap" data-agree-wrap>
					<div class="policy_all"><span class="designChk"><input type="checkbox" id="agree_all" data-agree-all><label for="agree_all">아래 내용에 모두 동의합니다</label></span></div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_priv" name="agree_priv" required data-agree data-label="개인정보 수집 · 이용 동의"><label for="agree_priv"><span class="need">[필수]</span>개인정보 수집 · 이용 동의</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_priv_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_priv_body" hidden><div tabindex="0">수집 항목: 이름 · 휴대전화 · 이메일<br>수집 목적: 신청 확인 · 일정 안내 문자 발송<br>보유 기간: 지원 · 교육이 끝나고 3년<br>동의하지 않을 수 있으며, 동의하지 않으면 신청할 수 없습니다.</div></div>
					</div>
				</div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3"><span>다음</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="c3_tit">
				<h2 id="c3_tit" class="step_tit">예약 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">예약하기</button></div></div>
			</section>
			</form>
			<section class="step_panel" id="step_done" hidden aria-labelledby="done_tit">
				<div class="done_box">
					<i class="icon-circle-check" aria-hidden="true"></i>
					<h2 id="done_tit" class="step_tit">상담을 예약했습니다</h2>
					<p>상담 전날 문자로 다시 알려 드립니다. 마이페이지에서 바로 취소할 수 있습니다.</p>
					<dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
					<div class="dl_tb_group" id="done_sum"></div>
					<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/consult/myConsult.jsp" class="btn btn-primary">예약 내역 보기</a><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp" class="btn btn-line-dark">교육 보기</a></div></div>
				</div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
