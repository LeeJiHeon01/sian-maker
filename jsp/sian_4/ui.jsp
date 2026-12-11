<%-- 시안 4 컴포넌트 모음 : main.css 없이 공통 부품(12px 버튼 · 섹션 머리 · 배지 · 폼 칸 · 고르기 버튼 · 체크 · 내려받기 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_4/include/head.jsp" %>
<title>컴포넌트 모음 | 오르빗웍스 ORBIT WORKS</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_4/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<div class="sec_head">
			<div>
				<p class="sec_eyebrow">시안 4</p>
				<h1 class="sec_tit">컴포넌트 모음</h1>
				<p class="sec_exp">시안 4에서 여러 화면이 같이 쓰는 부품입니다.</p>
			</div>
			<a href="#" class="more_link" data-soon>더보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
		</div>

		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼</h2>
			<div class="ui_row">
				<a href="#" class="btn btn-primary" data-soon>솔루션 알아보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="#" class="btn btn-dark" data-soon>회사소개서</a>
				<a href="#" class="btn btn-primary sm" data-soon>작은 버튼</a>
				<button type="button" class="btn btn-primary" disabled>보내는 중…</button>
			</div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_badge">
			<h2 id="ui_badge">배지</h2>
			<div class="ui_row"><span class="badge">자동차 부품</span><span class="badge dark">2차전지</span></div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_form">
			<h2 id="ui_form">폼 칸</h2>
			<form class="ui_box" id="ui_form_box" novalidate>
				<div class="form_group"><label class="form_label" for="ui_company">회사명<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="ui_company" name="company" class="form_control" required></div>
				<div class="form_group"><label class="form_label" for="ui_mail">이메일</label><input type="email" id="ui_mail" name="mail" class="form_control" data-check="email" placeholder="name@company.co.kr"></div>
				<fieldset class="form_group">
					<legend class="form_label">관심 분야</legend>
					<div class="pick_group"><label><input type="radio" name="ui_pick" checked><span>스마트팩토리 구축</span></label><label><input type="radio" name="ui_pick"><span>AI 품질검사</span></label></div>
				</fieldset>
				<div class="form_group"><label class="designChk"><input type="checkbox" checked><span class="chk_box"><i class="icon-check" aria-hidden="true"></i></span><span>개인정보 수집 · 이용에 동의합니다.</span></label></div>
				<button type="submit" class="btn btn-primary btn_submit">검사해 보기</button>
			</form>
		</section>

		<section class="ui_sec" aria-labelledby="ui_file">
			<h2 id="ui_file">내려받기</h2>
			<div class="ui_row"><a href="#" data-soon class="file_btn btn-dark"><i class="icon-download" aria-hidden="true"></i>회사소개서 내려받기 <small>PDF · 4.2MB</small></a></div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_toast">
			<h2 id="ui_toast">토스트</h2>
			<div class="ui_row"><button type="button" class="btn btn-dark sm" data-soon>준비 중 알림 보기</button></div>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_4/include/footer.jsp" %>
<script defer src="${pageContext.request.contextPath}/js/sian_4/ui-page.js"></script>
</body>
</html>
