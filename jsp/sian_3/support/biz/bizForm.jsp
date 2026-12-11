<%-- 시안 3 지원사업 신청 : 세 단계로 신청하고 신청번호를 받습니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>지원사업 신청 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/support/biz/bizForm.js"></script>
</head>
<body data-page="biz" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">지원사업</p>
			<h1 class="sub_tit">지원사업 신청</h1>
			<p class="sub_exp">세 단계로 신청하고 신청번호를 받습니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업 공고</a></li><li aria-current="page">지원사업 신청</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="지원사업 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" data-menu="biz">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp" data-menu="fund">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp" data-menu="finder">맞춤 지원 찾기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<ol class="step_list" aria-label="진행 단계"><li aria-current="step">지원사업 확인 · 동의</li><li>신청자 정보</li><li>확인</li></ol>
			<form id="apply_form" novalidate>
			<section class="step_panel" id="step_1" aria-labelledby="s1_tit">
				<h2 id="s1_tit" class="step_tit">지원사업 확인 · 동의</h2>
				<div class="dl_tb_group" id="course_sum"></div>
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
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_true" name="agree_true" required data-agree data-label="사실 확인 동의"><label for="agree_true"><span class="need">[필수]</span>사실 확인 동의</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_true_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_true_body" hidden><div tabindex="0">신청 내용이 사실과 다르면 선정을 취소하고 받은 지원을 돌려받을 수 있습니다.</div></div>
					</div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_sms" name="agree_sms" data-agree data-label="센터 소식 문자 받기"><label for="agree_sms"><span class="need opt">[선택]</span>센터 소식 문자 받기</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_sms_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_sms_body" hidden><div tabindex="0">새 공고와 교육 소식을 문자로 보냅니다.</div></div>
					</div>
				</div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="#" class="btn btn-line-dark" id="back_detail">공고로 돌아가기</a></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2"><span>다음</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button></div></div>
			</section>
			<section class="step_panel" id="step_2" hidden aria-labelledby="s2_tit">
				<h2 id="s2_tit" class="step_tit">신청자 정보</h2>
				<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="ap_name">대표자</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span><small>회원 정보에서 가져옴</small></dt><dd><input type="text" id="ap_name" name="name" class="form_control input300" readonly required></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="ap_shop">상호</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="ap_shop" name="shop" class="form_control" required maxlength="30"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="ap_phone">휴대전화</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="ap_phone" name="phone" class="form_control input300" required data-check="phone" placeholder="010-0000-0000"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="ap_memo">남길 말</label></dt><dd><textarea id="ap_memo" name="memo" class="form_control" maxlength="300" placeholder="상담사에게 미리 알릴 점 (300자 이내)"></textarea></dd></dl></div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="button" class="btn btn-primary" data-next="3"><span>다음</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button></div></div>
			</section>
			<section class="step_panel" id="step_3" hidden aria-labelledby="s3_tit">
				<h2 id="s3_tit" class="step_tit">신청 내용 확인</h2>
				<div class="dl_tb_group" id="confirm_sum"></div>
				<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="2">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary lg">신청하기</button></div></div>
			</section>
			</form>
			<section class="step_panel" id="step_done" hidden aria-labelledby="done_tit">
				<div class="done_box">
					<i class="icon-circle-check" aria-hidden="true"></i>
					<h2 id="done_tit" class="step_tit">지원사업 신청을 받았습니다</h2>
					<p>서류 검토는 2주 걸립니다. 보완이 필요하면 담당자가 전화드립니다.</p>
					<dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
					<div class="dl_tb_group" id="done_sum"></div>
					<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/apply/myApply.jsp" class="btn btn-primary">신청 내역 보기</a><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" class="btn btn-line-dark">다른 공고 보기</a></div></div>
				</div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
