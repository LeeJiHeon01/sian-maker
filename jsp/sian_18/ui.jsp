<%-- 시안 18 컴포넌트 모음 : main.css 없이 공통 부품(버튼 · 섹션 머리 · 이동 링크 · 상태 칩 · 탭 · 폼 칸 · 체크 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_18/include/head.jsp" %>
<script defer src="${pageContext.request.contextPath}/js/sian_18/ui-page.js"></script>
<title>컴포넌트 모음 | 동해산업진흥원</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_18/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<div class="main_head">
			<div>
				<span class="eyebrow">시안 18</span>
				<h1 class="main_tit">컴포넌트 모음</h1>
				<p class="main_exp">시안 18에서 여러 화면이 같이 쓰는 부품입니다.</p>
			</div>
			<a href="#" class="link_more" data-soon>더보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
		</div>

		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼</h2>
			<div class="ui_row">
				<a href="#" class="btn btn-primary" data-soon>신청하기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="#" class="btn btn-dark" data-soon>지원 상담 예약</a>
				<a href="#" class="btn btn-line-dark" data-soon>서식 내려받기</a>
				<a href="#" class="btn btn-primary sm" data-soon>작은 버튼</a>
				<button type="button" class="btn btn-primary" disabled>접수 마감</button>
			</div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_state">
			<h2 id="ui_state">상태 칩 · 마감 표시</h2>
			<div class="ui_row"><span class="state ing">접수 중</span><span class="state soon">접수 예정</span><span class="state end">결과 발표</span><span class="d_day">D-3</span><span class="cate">기술개발</span></div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_tab">
			<h2 id="ui_tab">탭</h2>
			<div class="tab_list" role="tablist" aria-label="탭 예시" data-ui-tabs>
				<button type="button" role="tab" id="ut_1" aria-controls="up_1" aria-selected="true">공지사항</button>
				<button type="button" role="tab" id="ut_2" aria-controls="up_2" aria-selected="false" tabindex="-1">보도자료</button>
			</div>
			<div role="tabpanel" id="up_1" aria-labelledby="ut_1" data-state="open"><p class="ui_box">공지사항 패널</p></div>
			<div role="tabpanel" id="up_2" aria-labelledby="ut_2" hidden><p class="ui_box">보도자료 패널</p></div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_form">
			<h2 id="ui_form">폼 칸</h2>
			<form class="ui_box" id="ui_form_box" novalidate>
				<div class="form_group"><label class="form_label" for="ui_biz">사업자등록번호<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="ui_biz" name="biz" class="form_control" inputmode="numeric" data-check="biz" required><p class="form_exp">숫자만 입력해도 됩니다.</p></div>
				<div class="form_group"><label class="form_label" for="ui_tel">담당자 전화</label><input type="tel" id="ui_tel" name="tel" class="form_control" data-check="tel"></div>
				<div class="form_group"><label class="designChk" for="ui_agree"><input type="checkbox" id="ui_agree" name="agree" required>개인정보 수집 · 이용 동의 (필수)</label></div>
				<div class="form_group"><button type="submit" class="btn btn-primary">확인<i class="icon-arrow-right" aria-hidden="true"></i></button></div>
			</form>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_18/include/footer.jsp" %>
</body>
</html>
