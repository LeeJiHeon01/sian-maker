<%-- 시안 2 회원가입 : 약관 동의 · 정보 입력 두 단계로 가입합니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>회원가입 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/member.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/member/join/join.js"></script>
</head>
<body data-page="join" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp">회원</a></li><li aria-current="page">회원가입</li></ol></nav>
				<p class="sub_cate">회원</p>
				<h1 class="sub_tit">회원가입</h1>
				<p class="sub_exp">약관 동의 · 정보 입력 두 단계로 가입합니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="회원 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">회원<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">회원가입<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" data-menu="login">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/join/join.jsp" data-menu="join">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp" data-menu="find">아이디 · 비밀번호 찾기</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="member_box wide">
			<ol class="step_list" aria-label="진행 단계"><li aria-current="step">약관 동의</li><li>정보 입력</li><li>가입 완료</li></ol>
				<form id="join_form" novalidate>
				<section class="step_panel" id="step_1" aria-labelledby="j1_tit">
					<h2 id="j1_tit" class="step_tit">약관 동의</h2>
				<div class="policy_wrap" data-agree-wrap>
					<div class="policy_all"><span class="designChk"><input type="checkbox" id="agree_all" data-agree-all><label for="agree_all">아래 내용에 모두 동의합니다</label></span></div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_terms" name="agree_terms" required data-agree data-label="이용약관 동의"><label for="agree_terms"><span class="need">[필수]</span>이용약관 동의</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_terms_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_terms_body" hidden><div tabindex="0">제1조(목적) 이 약관은 가람시 평생학습관 누리집 이용 조건과 절차를 정합니다. 제2조(회원) 회원은 본인 정보로 가입해야 하며, 다른 사람 정보로 가입하면 이용을 멈출 수 있습니다.</div></div>
					</div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_priv" name="agree_priv" required data-agree data-label="개인정보 수집 · 이용 동의"><label for="agree_priv"><span class="need">[필수]</span>개인정보 수집 · 이용 동의</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_priv_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_priv_body" hidden><div tabindex="0">수집 항목: 아이디 · 비밀번호 · 이름 · 생년월일 · 휴대전화 · 이메일<br>수집 목적: 회원 관리, 수강 · 대관 신청 확인<br>보유 기간: 탈퇴할 때까지</div></div>
					</div>
					<div class="policy">
						<div class="policy_head">
							<span class="designChk"><input type="checkbox" id="agree_ad" name="agree_ad" data-agree data-label="강좌 소식 받기"><label for="agree_ad"><span class="need opt">[선택]</span>강좌 소식 받기</label></span>
							<button type="button" class="policy_toggle" aria-expanded="false" aria-controls="agree_ad_body"><span>내용 보기</span><i class="icon-chevron-down" aria-hidden="true"></i></button>
						</div>
						<div class="policy_body" id="agree_ad_body" hidden><div tabindex="0">새 학기 강좌 안내를 문자 · 이메일로 보냅니다.</div></div>
					</div>
				</div>
					<div class="btn_wrap"><div class="btn_right"><button type="button" class="btn btn-primary" data-next="2">다음<i class="icon-arrow-right" aria-hidden="true"></i></button></div></div>
				</section>
				<section class="step_panel" id="step_2" hidden aria-labelledby="j2_tit">
					<h2 id="j2_tit" class="step_tit">정보 입력</h2>
					<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="jn_id">아이디</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><div class="input_group"><input type="text" id="jn_id" name="id" class="form_control" required data-check="id" data-need="id_chk" autocomplete="username"><button type="button" class="btn btn-line-dark" id="id_chk" data-need-msg="아이디 중복 확인을 해 주세요.">중복 확인</button></div><p class="form_exp">영문 소문자로 시작, 5~12자</p><p class="form_ok" id="id_ok" hidden><i class="icon-circle-check" aria-hidden="true"></i>쓸 수 있는 아이디입니다.</p></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="jn_pw">비밀번호</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><div class="pw_field"><input type="password" id="jn_pw" name="pw" class="form_control" required data-check="pw" autocomplete="new-password" aria-describedby="pw_level"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false"><i class="icon-eye" aria-hidden="true"></i></button></div><p class="caps_msg" hidden><i class="icon-circle-alert" aria-hidden="true"></i>Caps Lock이 켜져 있습니다.</p><div class="pw_meter" id="pw_meter" aria-hidden="true"><span></span><span></span><span></span><span></span></div><p class="pw_level" id="pw_level" aria-live="polite">영문 · 숫자 · 특수문자를 섞어 8~16자</p></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="jn_pw2">비밀번호 확인</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="password" id="jn_pw2" name="pw2" class="form_control" required data-check="same:#jn_pw" autocomplete="new-password"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="jn_name">이름</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="jn_name" name="name" class="form_control" required autocomplete="name"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="jn_birth">생년월일</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="jn_birth" name="birth" class="form_control" required data-check="birth" inputmode="numeric" maxlength="10" placeholder="예) 1975-03-08"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="jn_phone">휴대전화</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="jn_phone" name="phone" class="form_control" required data-check="phone" autocomplete="tel" placeholder="010-0000-0000"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="jn_email">이메일</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="email" id="jn_email" name="email" class="form_control" required data-check="email" autocomplete="email"></dd></dl></div>
					</div>
					<div class="btn_wrap"><div class="btn_left"><button type="button" class="btn btn-line-dark" data-prev="1">이전</button></div><div class="btn_right"><button type="submit" class="btn btn-primary">가입하기</button></div></div>
				</section>
				</form>
				<section class="step_panel" id="step_3" hidden aria-labelledby="j3_tit">
					<div class="done_box"><i class="icon-circle-check" aria-hidden="true"></i><h2 id="j3_tit" class="step_tit">가입을 마쳤습니다</h2><p><strong id="join_name"></strong>님, 이제 수강 · 대관을 신청할 수 있습니다.</p>
					<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp" class="btn btn-primary">강좌 둘러보기</a><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" class="btn btn-line-dark">로그인</a></div></div></div>
				</section>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
