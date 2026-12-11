<%-- 시안 21 메인 : 먹색 면 + 사진 반반 비주얼(소화기 수량 계산 3단계) → 핵심 사실 4칸 띠 → 제품 탭 + 넓은 판 → 형식승인 현황표 → 교체 주기 번호 줄 → 납품 사례 대표 하나 + 줄 목록 → 교육 / 점검 두 색 나눔 → 자료실 내려받기 → 견적 행동 띠 → 인증 · 시험 기관 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_21/include/head.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_21/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_21/main.js"></script>
<title>든든세이프 | 소화기 · 방염 자재 제조</title>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_21/include/header.jsp" %>
<main id="main_con" class="main_wrap">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="visual_wrap">
			<div class="visual_left">
				<div class="visual_inner">
					<p class="visual_label">1998년부터 · 형식승인 소화기 제조</p>
					<h1 id="visual_tit">건물 관리자를 위한<br>소화기 · 방염 자재 제조사</h1>
					<form class="calc_box" id="calc_form" novalidate>
						<p class="calc_tit"><i class="icon-calculator" aria-hidden="true"></i>우리 건물에 필요한 소화기 수</p>
						<fieldset class="calc_step">
							<legend><span>1</span>건물 용도</legend>
							<div class="calc_uses" data-calc-uses></div>
						</fieldset>
						<div class="calc_step">
							<label for="calc_area" class="calc_label"><span>2</span>층 바닥 면적</label>
							<div class="input_group"><input type="number" id="calc_area" name="area" class="form_control" min="10" max="100000" value="660" inputmode="numeric"><span class="input_unit">㎡</span></div>
						</div>
						<div class="calc_result" aria-live="polite" data-calc-result></div>
					</form>
				</div>
			</div>
			<figure class="visual_photo"><img src="${pageContext.request.contextPath}/img/sian_21/hero-extinguisher.jpg" alt="짙은 회색 벽에 걸린 빨간 소화기와 사용법 표지" width="1400" height="933"></figure>
		</div>
	</section>

	<section class="main_facts" aria-label="회사 핵심 사실">
		<div class="inner">
			<dl class="fact_list" data-fact-list></dl>
			<p class="fact_basis">2026년 11월 30일 기준</p>
		</div>
	</section>

	<section class="main_prod" aria-labelledby="prod_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="prod_tit" class="main_tit">제품</h2>
				<p class="main_exp">세 가지 제품군의 쓰임과 규격을 봅니다.</p>
			</div>
			<div class="prod_tabs" role="tablist" aria-label="제품군" data-prod-tabs>
				<button type="button" role="tab" id="pt_ext" aria-controls="pp_ext" aria-selected="true">소화기</button>
				<button type="button" role="tab" id="pt_cloth" aria-controls="pp_cloth" aria-selected="false" tabindex="-1">방염 자재</button>
				<button type="button" role="tab" id="pt_exit" aria-controls="pp_exit" aria-selected="false" tabindex="-1">비상 유도등</button>
			</div>
			<div role="tabpanel" id="pp_ext" aria-labelledby="pt_ext" data-state="open" data-prod="ext"></div>
			<div role="tabpanel" id="pp_cloth" aria-labelledby="pt_cloth" hidden data-prod="cloth"></div>
			<div role="tabpanel" id="pp_exit" aria-labelledby="pt_exit" hidden data-prod="exit"></div>
		</div>
	</section>

	<section class="main_cert" aria-labelledby="cert_tit">
		<div class="inner cert_wrap">
			<div class="cert_head">
				<h2 id="cert_tit" class="main_tit">형식승인 현황</h2>
				<p class="main_exp">제품마다 승인 번호와 유효 기간입니다. 2026년 12월 1일 기준</p>
			</div>
			<div class="cert_tb" tabindex="0" role="region" aria-label="형식승인 현황 표">
				<table class="tb_normal">
					<caption class="sr_only">형식승인 현황 : 제품, 승인 번호, 유효 기간, 상태</caption>
					<colgroup><col><col class="width25"><col class="width15"><col class="width15"></colgroup>
					<thead><tr><th scope="col">제품</th><th scope="col">승인 번호</th><th scope="col">유효 기간</th><th scope="col">상태</th></tr></thead>
					<tbody data-cert-list></tbody>
				</table>
			</div>
		</div>
	</section>

	<section class="main_cycle" aria-labelledby="cycle_tit">
		<div class="inner cycle_wrap">
			<div class="cycle_head">
				<h2 id="cycle_tit" class="main_tit">소화기 10년, 이렇게 관리합니다</h2>
				<p class="main_exp">설치부터 교체까지 할 일을 순서대로 적었습니다.</p>
				<a href="#" class="link_more" data-soon>교체 알림 신청<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ol class="cycle_list" data-cycle-list></ol>
		</div>
	</section>

	<section class="main_case" aria-labelledby="case_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="case_tit" class="main_tit">납품 사례</h2>
				<a href="#" class="link_more" data-soon>사례 전체<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="case_wrap" data-case></div>
		</div>
	</section>

	<section class="main_service" aria-label="교육 · 점검 서비스">
		<div class="service_wrap">
			<a href="#" class="service_box service_dark" data-soon>
				<img src="${pageContext.request.contextPath}/img/sian_21/edu-hydrant.jpg" alt="" loading="lazy">
				<span class="service_txt"><span class="service_label">소방 안전 교육</span><strong>관리자 · 직원 대상 소화기 사용 실습</strong><span>매달 둘째 · 넷째 목요일 14시, 회당 20명 · 무료</span><span class="link_more inv">교육 신청<i class="icon-arrow-right" aria-hidden="true"></i></span></span>
			</a>
			<a href="#" class="service_box service_light" data-soon>
				<span class="service_txt"><span class="service_label">정기 점검 예약</span><strong>압력 · 약제 · 유도등 배터리를 한 번에</strong><span>소화기 50대 이상 건물은 점검비 없음 · 평일 08~18시 방문</span><span class="link_more">점검 예약<i class="icon-arrow-right" aria-hidden="true"></i></span></span>
			</a>
		</div>
	</section>

	<section class="main_file" aria-labelledby="file_tit">
		<div class="inner file_wrap">
			<h2 id="file_tit" class="main_tit">자료실</h2>
			<ul class="file_list" data-file-list></ul>
		</div>
	</section>

	<section class="main_cta" aria-labelledby="cta_tit">
		<div class="inner cta_wrap">
			<div>
				<h2 id="cta_tit">건물 도면을 보내 주시면 수량 · 위치까지 견적을 드립니다</h2>
				<p>평일 접수 기준 하루 안에 회신 · 1,000㎡ 이상은 현장 방문 무료</p>
			</div>
			<div class="cta_btns">
				<a href="#" class="btn btn-light" data-soon>견적 문의<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="tel:00071190001" class="btn btn-line-light"><i class="icon-phone" aria-hidden="true"></i>000-7119-0001</a>
			</div>
		</div>
	</section>
</main>

<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner">
		<h2 id="link_tit" class="link_head">인증 · 시험 기관</h2>
		<ul class="roll_list" data-org-list></ul>
	</div>
</section>
<%@ include file="/jsp/sian_21/include/footer.jsp" %>
</body>
</html>
