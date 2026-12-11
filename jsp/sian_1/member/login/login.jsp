<%-- 시안 1 로그인 : 아이디와 비밀번호로 로그인합니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>로그인 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/member.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/member/login/login.js"></script>
</head>
<body data-page="login" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp">회원</a></li><li aria-current="page">로그인</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate">회원</p>
				<h1 class="sub_tit">로그인</h1>
				<p class="sub_exp">아이디와 비밀번호로 로그인합니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="회원 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp" data-menu="login">로그인</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/join.jsp" data-menu="join">회원가입</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp" data-menu="find">아이디 · 비밀번호 찾기</a></li>
			</ul></div>
		</nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="member_box">
				<div class="member_head"><h2>로그인</h2><p>수강 신청 · 대관 신청 · 마이페이지는 로그인한 뒤 쓸 수 있습니다.</p></div>
				<form id="login_form" class="member_form" novalidate>
					<div class="form_group"><label for="lg_id" class="form_label">아이디</label><input type="text" id="lg_id" name="id" class="form_control" required minlength="5" autocomplete="username"></div>
					<div class="form_group"><label for="lg_pw" class="form_label">비밀번호</label><div class="pw_field"><input type="password" id="lg_pw" name="pw" class="form_control" required minlength="8" autocomplete="current-password"><button type="button" class="pw_toggle" aria-label="비밀번호 보기" aria-pressed="false"><i class="icon-eye" aria-hidden="true"></i></button></div><p class="caps_msg" hidden><i class="icon-circle-alert" aria-hidden="true"></i>Caps Lock이 켜져 있습니다.</p></div>
					<div class="member_opt"><span class="designChk"><input type="checkbox" id="lg_save"><label for="lg_save">아이디 저장</label></span><span class="member_links"><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp">아이디 찾기</a><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp?tab=pw">비밀번호 찾기</a></span></div>
					<button type="submit" class="btn btn-primary lg btn_submit">로그인</button>
					<p class="demo_note">시안에서는 5자 이상 아이디와 8자 이상 비밀번호면 가상 회원 「김가람」으로 들어갑니다.</p>
				</form>
				<div class="member_join"><p>아직 회원이 아니면 1분이면 가입할 수 있습니다.</p><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/join.jsp" class="btn btn-line-dark sm">회원가입<i class="icon-arrow-right" aria-hidden="true"></i></a></div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
