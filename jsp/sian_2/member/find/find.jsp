<%-- 시안 2 아이디 · 비밀번호 찾기 : 가입할 때 쓴 휴대전화 번호로 찾습니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>아이디 · 비밀번호 찾기 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/member.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/member/find/find.js"></script>
</head>
<body data-page="find" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp">회원</a></li><li aria-current="page">아이디 · 비밀번호 찾기</li></ol></nav>
				<p class="sub_cate">회원</p>
				<h1 class="sub_tit">아이디 · 비밀번호 찾기</h1>
				<p class="sub_exp">가입할 때 쓴 휴대전화 번호로 찾습니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="회원 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">회원<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">아이디 · 비밀번호 찾기<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" data-menu="login">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/join/join.jsp" data-menu="join">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp" data-menu="find">아이디 · 비밀번호 찾기</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="member_box">
				<div class="find_tab" role="tablist" aria-label="찾을 것 고르기" id="find_tab">
					<button type="button" role="tab" id="ft_id" aria-controls="fp_id" aria-selected="true" data-tab="id">아이디 찾기</button>
					<button type="button" role="tab" id="ft_pw" aria-controls="fp_pw" aria-selected="false" tabindex="-1" data-tab="pw">비밀번호 찾기</button>
				</div>
				<div role="tabpanel" id="fp_id" aria-labelledby="ft_id">
					<form id="find_id_form" class="member_form" novalidate>
						<div class="form_group"><label for="fi_name" class="form_label">이름</label><input type="text" id="fi_name" class="form_control" required></div>
						<div class="form_group"><label for="fi_phone" class="form_label">휴대전화</label><input type="tel" id="fi_phone" class="form_control" required data-check="phone" placeholder="010-0000-0000"></div>
						<button type="submit" class="btn btn-primary btn_submit">아이디 찾기</button>
					</form>
					<div class="find_result" id="id_result" hidden aria-live="polite"><p>가입한 아이디</p><strong>lear*****01</strong><p>2024.03.02 가입</p><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" class="btn btn-primary sm">로그인</a></div>
				</div>
				<div role="tabpanel" id="fp_pw" aria-labelledby="ft_pw" hidden>
					<form id="find_pw_form" class="member_form" novalidate>
						<div class="form_group"><label for="fp_uid" class="form_label">아이디</label><input type="text" id="fp_uid" class="form_control" required></div>
						<div class="form_group"><label for="fp_phone" class="form_label">휴대전화</label><input type="tel" id="fp_phone" class="form_control" required data-check="phone" placeholder="010-0000-0000"></div>
						<button type="submit" class="btn btn-primary btn_submit">임시 비밀번호 받기</button>
					</form>
					<div class="find_result" id="pw_result" hidden aria-live="polite"><p>입력한 번호로 임시 비밀번호를 보냈습니다.</p><strong>010-****-7730</strong><p>로그인한 뒤 바로 바꿔 주세요.</p><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" class="btn btn-primary sm">로그인</a></div>
				</div>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
