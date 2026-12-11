<%-- 시안 3 교육 신청 안내 : 신청 순서와 이용 기준입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>교육 신청 안내 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="guide" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">교육 · 컨설팅</p>
			<h1 class="sub_tit">교육 신청 안내</h1>
			<p class="sub_exp">신청 순서와 이용 기준입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp">교육 · 컨설팅</a></li><li aria-current="page">교육 신청 안내</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="교육 · 컨설팅 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp" data-menu="edu">경영 교육</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" data-menu="consult">1:1 컨설팅 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/guide/guide.jsp" data-menu="guide">교육 신청 안내</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<section aria-labelledby="g1">
				<h2 class="sm_tit" id="g1">교육 신청 순서</h2>
				<ol class="flow_list">
					<li><strong>회원가입 · 로그인</strong><span>사업장 정보 한 번 등록</span></li>
					<li><strong>교육 고르기</strong><span>한 달에 세 개까지</span></li>
					<li><strong>신청</strong><span>먼저 신청한 순서</span></li>
					<li><strong>전날 문자 안내</strong><span>장소 · 준비물</span></li>
				</ol>
			</section>
			<section class="sub_sec" aria-labelledby="g2">
				<h2 class="sm_tit" id="g2">알아 두세요</h2>
				<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">교육 · 상담 이용 기준</caption><colgroup><col class="width30"><col></colgroup><tbody>
					<tr><th scope="row">비용</th><td>교육 · 1:1 컨설팅 모두 무료</td></tr>
					<tr><th scope="row">컨설팅 횟수</th><td>한 사람이 한 해에 세 번까지</td></tr>
					<tr><th scope="row">결석</th><td>알리지 않고 두 번 빠지면 그해 남은 교육 신청 제한</td></tr>
					<tr><th scope="row">취소</th><td>교육 하루 전까지 마이페이지에서</td></tr>
				</tbody></table></div>
				<div class="btn_wrap"><div class="btn_right"><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp" class="btn btn-primary"><span>교육 보러 가기</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a></div></div>
			</section>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
