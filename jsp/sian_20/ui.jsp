<%-- 시안 20 컴포넌트 모음 : main.css 없이 공통 부품(알약 버튼 · 섹션 머리 · 이동 링크 · 상태 · 알약 탭 · 폼 칸 · 체크 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_20/include/head.jsp" %>
<script defer src="${pageContext.request.contextPath}/js/sian_20/ui-page.js"></script>
<title>컴포넌트 모음 | 해솔시 관광재단</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_20/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<div class="main_head">
			<h1 class="main_tit">컴포넌트 모음</h1>
			<p class="main_exp">시안 20에서 여러 화면이 같이 쓰는 부품입니다.</p>
		</div>
		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼 · 이동 링크</h2>
			<div class="ui_row">
				<a href="#" class="btn btn-primary" data-soon>예약하기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="#" class="btn btn-light" data-soon>패스 사기</a>
				<a href="#" class="btn btn-line-light" data-soon>안내 전화</a>
				<button type="button" class="btn btn-primary" disabled>마감</button>
				<a href="#" class="link_more" data-soon>알림 전체<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_tab">
			<h2 id="ui_tab">탭 · 상태</h2>
			<div role="tablist" aria-label="탭 예시" data-ui-tabs>
				<button type="button" role="tab" id="ut_1" aria-controls="up_1" aria-selected="true">반나절</button>
				<button type="button" role="tab" id="ut_2" aria-controls="up_2" aria-selected="false" tabindex="-1">하루</button>
			</div>
			<div role="tabpanel" id="up_1" aria-labelledby="ut_1" data-state="open"><p class="ui_box"><span class="state">남은 자리 12석</span> <span class="state end">마감</span> <span class="cate">공지</span></p></div>
			<div role="tabpanel" id="up_2" aria-labelledby="ut_2" hidden><p class="ui_box">하루 패널</p></div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_form">
			<h2 id="ui_form">폼 칸</h2>
			<form class="ui_box" id="ui_form_box" novalidate>
				<div class="form_group"><label class="form_label" for="ui_name">예약자 이름<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="ui_name" name="name" class="form_control" required></div>
				<div class="form_group"><label class="designChk" for="ui_agree"><input type="checkbox" id="ui_agree" name="agree" required>개인정보 수집 · 이용 동의 (필수)</label></div>
				<div class="form_group"><button type="submit" class="btn btn-primary">확인</button></div>
			</form>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_20/include/footer.jsp" %>
</body>
</html>
