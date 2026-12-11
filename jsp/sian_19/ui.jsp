<%-- 시안 19 컴포넌트 모음 : main.css 없이 공통 부품(직각 버튼 · 지면형 섹션 머리 · 이동 링크 · 상태 · 고르기 버튼 · 폼 칸 · 체크 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_19/include/head.jsp" %>
<script defer src="${pageContext.request.contextPath}/js/sian_19/ui-page.js"></script>
<title>컴포넌트 모음 | 가온대학교 산학협력단</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_19/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<div class="main_head">
			<h1 class="main_tit">컴포넌트 모음</h1>
			<p class="main_exp">시안 19에서 여러 화면이 같이 쓰는 부품입니다.</p>
		</div>
		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼</h2>
			<div class="ui_row">
				<a href="#" class="btn btn-primary" data-soon>상담 신청하기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="#" class="btn btn-line-primary" data-soon>규정 · 서식</a>
				<a href="#" class="btn btn-primary sm" data-soon>작은 버튼</a>
				<button type="button" class="btn btn-primary" disabled>마감</button>
			</div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_state">
			<h2 id="ui_state">상태 · 분류 · 고르기</h2>
			<div class="ui_row"><span class="state ing">접수 중</span><span class="state">통상실시</span><span class="state end">마감</span><span class="cate">소재 · 화학</span>
				<span role="group" aria-label="고르기 예시" class="ui_row" data-ui-pick><button type="button" class="pick_btn" aria-pressed="true">기업 담당자</button><button type="button" class="pick_btn" aria-pressed="false">교내 연구자</button></span></div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_form">
			<h2 id="ui_form">폼 칸</h2>
			<form class="ui_box" id="ui_form_box" novalidate>
				<div class="form_group"><label class="form_label" for="ui_company">회사명<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="ui_company" name="company" class="form_control" required></div>
				<div class="form_group"><label class="form_label" for="ui_mail">이메일<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="email" id="ui_mail" name="mail" class="form_control" required></div>
				<div class="form_group"><label class="designChk" for="ui_agree"><input type="checkbox" id="ui_agree" name="agree" required>개인정보 수집 · 이용 동의 (필수)</label></div>
				<div class="form_group"><button type="submit" class="btn btn-primary">확인</button></div>
			</form>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_19/include/footer.jsp" %>
</body>
</html>
