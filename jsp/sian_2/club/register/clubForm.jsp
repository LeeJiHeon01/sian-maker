<%-- 시안 2 동아리 등록 : 회원 5명 이상 학습 모임을 동아리로 등록합니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>동아리 등록 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_2/club/register/clubForm.js"></script>
</head>
<body data-page="clubForm" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li aria-current="page">동아리 등록</li></ol></nav>
				<p class="sub_cate">학습 동아리</p>
				<h1 class="sub_tit">동아리 등록</h1>
				<p class="sub_exp">회원 5명 이상 학습 모임을 동아리로 등록합니다.</p>
			</div>
			<div class="sub_photo"><img src="${pageContext.request.contextPath}/img/sian_2/banner-club.jpg" alt="" width="1600" height="900"></div>
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="학습 동아리 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">학습 동아리<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp" aria-current="page">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">동아리 등록<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp" data-menu="club">동아리 찾기</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/register/clubForm.jsp" data-menu="clubForm">동아리 등록</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/news/clubNewsList.jsp" data-menu="clubNews">활동 소식</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<div class="exp_wrap"><p class="exp_txt mark">회원 5명 이상, 한 달에 두 번 이상 모이는 학습 모임이면 등록할 수 있습니다.</p><p class="exp_txt">등록하면 동아리방 예약 · 활동비 지원(한 해 최대 80만 원) · 발표회 참가를 할 수 있습니다.</p></div>
			<form id="club_form" class="sub_sec" novalidate>
				<div class="dl_tb_group" id="form_area">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="cl_name">동아리 이름</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="cl_name" name="cname" class="form_control" required maxlength="20"></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="cl_cate">분야</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><select id="cl_cate" name="cate" class="form_select" required><option value="">고르기</option><option>인문</option><option>예술</option><option>생활</option><option>봉사</option></select></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="cl_leader">대표자</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="cl_leader" name="leader" class="form_control" required></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="cl_phone">대표자 연락처</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="tel" id="cl_phone" name="phone" class="form_control" required data-check="phone" placeholder="010-0000-0000"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="cl_members">회원 수</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><div class="input_group"><input type="number" id="cl_members" name="members" class="form_control input100" required min="5" max="60" data-label="회원 수"><span class="input_unit">명</span></div><p class="form_exp">5명 이상</p></dd></dl><dl class="dl_tb dl_tb_twin"><dt><label for="cl_meet">모임 때</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="cl_meet" name="meet" class="form_control" required placeholder="예) 격주 토 10:00"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="cl_plan">활동 계획</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><textarea id="cl_plan" name="plan" class="form_control" required minlength="30" maxlength="1000" placeholder="한 해 동안 무엇을 배우고 어떻게 나눌지 30자 이상 적어 주세요."></textarea></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="cl_file">회원 명단</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><div class="designFile"><input type="file" id="cl_file" name="file" required accept=".hwp,.hwpx,.xlsx,.pdf" data-max-mb="10" data-label="회원 명단"><label for="cl_file"><i class="icon-paperclip" aria-hidden="true"></i>파일 고르기</label><span class="file_name">선택한 파일 없음</span></div><p class="form_exp">HWP · XLSX · PDF, 10MB 이하. 이름 · 연락처 뒤 네 자리만 적어 주세요.</p></dd></dl></div>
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
				</div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp" class="btn btn-line-dark">목록</a></div><div class="btn_right"><button type="submit" class="btn btn-primary">등록 신청</button></div></div>
			</form>
			<section id="step_done" class="step_panel" hidden aria-labelledby="done_tit">
				<div class="done_box"><i class="icon-circle-check" aria-hidden="true"></i><h2 id="done_tit" class="step_tit">등록 신청을 받았습니다</h2><p>평생학습팀이 일주일 안에 대표자에게 연락드립니다.</p><dl class="done_no"><dt>신청번호</dt><dd id="done_no">-</dd></dl>
				<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp" class="btn btn-primary">동아리 찾기</a></div></div></div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
