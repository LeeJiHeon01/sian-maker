<%-- 시안 18 메인 : 벤토 비주얼(큰 사진 판 + 통합검색 탭 판 + 마감 임박 채운 판) → 바로가기 걸침 → 공고 현황표 → 분야 사진 + 아코디언 → 진한 현황 띠 → 교육 · 행사 목록 + 미리보기 → 입주기업 괘선 카드 → 세로 머리 알림 탭 → 번호 들여쓰기 절차 → 상담 행동 띠 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_18/include/head.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_18/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_18/main.js"></script>
<title>동해산업진흥원</title>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_18/include/header.jsp" %>
<main id="main_con" class="main_wrap">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner visual_wrap">
			<div class="visual_photo">
				<img src="${pageContext.request.contextPath}/img/sian_18/visual-industrial-park.jpg" alt="맑은 낮의 산업단지 전경" width="1600" height="1000">
				<div class="visual_txt">
					<p class="eyebrow">동해산업진흥원</p>
					<h1 id="visual_tit">동해안 중소기업의<br>기술 · 판로 · 인력 지원 창구</h1>
					<p class="visual_exp">기술개발 · 수출 · 재직자 교육 · 창업 입주 지원 — 2026년 12월 공고 4건 접수 중</p>
				</div>
			</div>
			<div class="visual_side">
				<section class="visual_search" aria-labelledby="vs_tit">
					<h2 id="vs_tit" class="search_tab"><i class="icon-search" aria-hidden="true"></i>통합검색</h2>
					<form class="search_box" action="#" data-soon role="search">
						<label for="vs_q" class="sr_only">공고 · 교육 · 기업 이름 검색</label>
						<input type="search" id="vs_q" name="q" class="form_control" placeholder="공고 · 교육 · 기업 이름">
						<button type="submit" class="btn btn-dark">찾기</button>
					</form>
					<p class="hot_tit">많이 찾는 말</p>
					<ul class="hot_list">
						<li><a href="#" data-soon>공정 자동화</a></li>
						<li><a href="#" data-soon>수출 바우처</a></li>
						<li><a href="#" data-soon>입주 모집</a></li>
						<li><a href="#" data-soon>시제품</a></li>
						<li><a href="#" data-soon>재직자 교육</a></li>
					</ul>
				</section>
				<a href="#" class="visual_due" data-soon>
					<span class="due_head"><span class="due_label">마감 임박 공고</span><span class="due_num" aria-label="마감까지 3일">D-3</span></span>
					<strong>2027년 지역 제조기업 공정 자동화 지원사업</strong>
					<span class="due_meta">12월 14일(월) 18:00 마감 · 기업당 최대 5,000만 원</span>
					<span class="link_more inv">공고 보기<i class="icon-arrow-right" aria-hidden="true"></i></span>
				</a>
			</div>
		</div>
	</section>

	<nav class="main_quick" aria-label="자주 찾는 메뉴">
		<div class="inner">
			<ul class="quick_list">
				<li class="on"><a href="#" data-soon><i class="icon-compass" aria-hidden="true"></i><strong>맞춤 지원사업 찾기</strong><span>업종 · 규모로 3분 안에</span></a></li>
				<li><a href="#biz"><i class="icon-megaphone" aria-hidden="true"></i><strong>사업공고</strong><span>접수 중 4건 · 예정 1건</span></a></li>
				<li><a href="#edu"><i class="icon-calendar-days" aria-hidden="true"></i><strong>교육 · 행사 신청</strong><span>12월 과정 3개 모집</span></a></li>
				<li><a href="#tenant"><i class="icon-building-2" aria-hidden="true"></i><strong>입주기업 안내</strong><span>빈 보육실 3실</span></a></li>
				<li><a href="#" data-soon><i class="icon-wrench" aria-hidden="true"></i><strong>공용 장비 예약</strong><span>장비 27종 · 평일 09~18시</span></a></li>
				<li><a href="#" data-soon><i class="icon-file-check" aria-hidden="true"></i><strong>신청 확인</strong><span>접수 · 선정 결과 조회</span></a></li>
			</ul>
		</div>
	</nav>

	<section class="main_biz" id="biz" aria-labelledby="biz_tit">
		<div class="inner">
			<div class="main_head">
				<div>
					<span class="eyebrow">접수 중 4건 · 마감 임박 2건</span>
					<h2 id="biz_tit" class="main_tit">사업공고</h2>
					<p class="main_exp">접수 중인 지원사업 공고를 마감이 가까운 순서로 확인합니다.</p>
				</div>
				<a href="#" class="link_more" data-soon>공고 전체 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="biz_filter" role="group" aria-label="공고 상태로 거르기" data-biz-filter>
				<button type="button" class="cate_chip" aria-pressed="true" data-filter="all">전체<small>6</small></button>
				<button type="button" class="cate_chip" aria-pressed="false" data-filter="ing">접수 중<small>4</small></button>
				<button type="button" class="cate_chip" aria-pressed="false" data-filter="due">마감 임박<small>2</small></button>
				<button type="button" class="cate_chip" aria-pressed="false" data-filter="soon">접수 예정<small>1</small></button>
				<button type="button" class="cate_chip" aria-pressed="false" data-filter="end">결과 발표<small>1</small></button>
			</div>
			<div class="biz_tb" tabindex="0" role="region" aria-label="사업공고 표, 좁은 화면에서는 옆으로 밀어 봅니다">
				<table class="tb_normal">
					<caption class="sr_only">사업공고 목록 : 상태, 분야, 공고명, 접수 기간, 지원 규모, 마감까지 남은 날</caption>
					<colgroup><col class="width10"><col class="width10"><col><col class="width20"><col class="width15"><col class="width10"></colgroup>
					<thead><tr><th scope="col">상태</th><th scope="col">분야</th><th scope="col">공고명</th><th scope="col">접수 기간</th><th scope="col">지원 규모</th><th scope="col">마감</th></tr></thead>
					<tbody data-biz-list></tbody>
				</table>
			</div>
		</div>
	</section>

	<section class="main_support" aria-labelledby="sup_tit">
		<div class="inner">
			<div class="main_head">
				<div>
					<span class="eyebrow">4개 분야 · 진행 공고 10건</span>
					<h2 id="sup_tit" class="main_tit">기업지원사업</h2>
					<p class="main_exp">네 분야를 열어 대상 · 지원 규모 · 진행 중인 공고 수를 봅니다.</p>
				</div>
				<a href="#" class="link_more" data-soon>맞춤 지원사업 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="sup_wrap">
				<figure class="sup_photo">
					<img src="${pageContext.request.contextPath}/img/sian_18/biz-tech-lab.jpg" alt="기술개발 지원 : 연구원이 시험 장비를 다루는 장면" width="1200" height="900" data-sup-photo>
					<figcaption data-sup-cap><span>01</span>기술개발 지원</figcaption>
				</figure>
				<div class="sup_list" data-sup-list></div>
			</div>
		</div>
	</section>

	<section class="main_status" aria-labelledby="stat_tit">
		<div class="inner stat_wrap">
			<div class="stat_head">
				<h2 id="stat_tit" class="main_tit">기업 지원 현황</h2>
				<p class="main_exp">올해 진흥원이 지원한 기업 · 예산 · 입주 · 교육 실적입니다.</p>
				<p class="stat_basis"><i class="icon-clock" aria-hidden="true"></i>2026년 11월 30일 기준 · 경영공시 자료</p>
			</div>
			<div class="stat_tb">
				<table class="tb_stat">
					<caption class="sr_only">기업 지원 현황 : 구분, 2025년, 2026년, 전년 대비</caption>
					<colgroup><col class="width25"><col class="width20"><col class="width20"><col></colgroup>
					<thead><tr><th scope="col">구분</th><th scope="col">2025년</th><th scope="col">2026년</th><th scope="col">전년 대비</th></tr></thead>
					<tbody data-stat-list></tbody>
				</table>
			</div>
		</div>
	</section>

	<section class="main_edu" id="edu" aria-labelledby="edu_tit">
		<div class="inner">
			<div class="main_head">
				<div>
					<span class="eyebrow">12월 ~ 1월 일정 5건</span>
					<h2 id="edu_tit" class="main_tit">교육 · 행사</h2>
					<p class="main_exp">다가오는 교육 · 행사를 날짜 순서로 보고 신청합니다.</p>
				</div>
				<a href="#" class="link_more" data-soon>교육 · 행사 전체 일정<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="edu_wrap">
				<ol class="edu_list" data-edu-list></ol>
				<div class="edu_view" data-edu-view aria-live="polite"></div>
			</div>
		</div>
	</section>

	<section class="main_tenant" id="tenant" aria-labelledby="tenant_tit">
		<div class="inner">
			<div class="main_head">
				<div>
					<h2 id="tenant_tit" class="main_tit">입주기업</h2>
					<p class="main_exp">창업보육센터 · 북평 산단 지원센터에 입주한 기업을 소개합니다.</p>
				</div>
				<dl class="tenant_room">
					<div><dt>빈 보육실</dt><dd><b>3</b>실 / 48실</dd></div>
					<div><dt>다음 모집</dt><dd><b>12.10</b> ~ 2027.01.09</dd></div>
					<div class="tenant_basis"><dt class="sr_only">기준</dt><dd>2026년 12월 1일 기준</dd></div>
				</dl>
			</div>
			<ul class="tenant_list" data-tenant-list></ul>
			<p class="tenant_more"><a href="#" class="link_more" data-soon>입주기업 96곳 모두 보기<i class="icon-arrow-right" aria-hidden="true"></i></a></p>
		</div>
	</section>

	<section class="main_board" aria-labelledby="board_tit">
		<div class="inner board_wrap">
			<div class="board_head">
				<h2 id="board_tit" class="main_tit">알림마당</h2>
				<p class="main_exp">공지 · 보도자료 · 서식을 한곳에서 봅니다.</p>
			</div>
			<div class="board_body">
				<div class="tab_list" role="tablist" aria-label="알림 종류" data-board-tabs>
					<button type="button" role="tab" id="bt_notice" aria-controls="bp_notice" aria-selected="true">공지사항</button>
					<button type="button" role="tab" id="bt_press" aria-controls="bp_press" aria-selected="false" tabindex="-1">보도자료</button>
					<button type="button" role="tab" id="bt_file" aria-controls="bp_file" aria-selected="false" tabindex="-1">자료실</button>
				</div>
				<div role="tabpanel" id="bp_notice" aria-labelledby="bt_notice" data-state="open"><ul class="board_list" data-board="notice"></ul></div>
				<div role="tabpanel" id="bp_press" aria-labelledby="bt_press" hidden><ul class="board_list" data-board="press"></ul></div>
				<div role="tabpanel" id="bp_file" aria-labelledby="bt_file" hidden><ul class="board_list" data-board="file"></ul></div>
				<p class="board_more"><a href="#" class="link_more" data-soon>알림마당 가기<i class="icon-arrow-right" aria-hidden="true"></i></a></p>
			</div>
		</div>
	</section>

	<section class="main_step" aria-labelledby="step_tit">
		<div class="inner step_wrap">
			<div class="step_head">
				<h2 id="step_tit" class="main_tit">처음 신청하는 기업</h2>
				<p class="main_exp">회원가입부터 협약까지 네 단계로 진행합니다.</p>
			</div>
			<ol class="step_list">
				<li><span class="step_num" aria-hidden="true">01</span><div><h3>기업 회원가입 · 기업 정보 등록</h3><p>사업자등록번호로 가입하고 업종 · 매출 · 근로자 수를 한 번 적어 두면 신청서에 자동으로 채워집니다.</p></div></li>
				<li><span class="step_num" aria-hidden="true">02</span><div><h3>맞춤 지원사업 찾기</h3><p>등록한 기업 정보로 지금 신청할 수 있는 공고만 골라 보여 줍니다. 마감 알림도 받을 수 있습니다.</p></div></li>
				<li><span class="step_num" aria-hidden="true">03</span><div><h3>온라인 신청 · 서류 제출</h3><p>사업계획서 서식을 내려받아 작성한 뒤 올립니다. 국세 · 지방세 완납증명은 행정정보 공동이용으로 대신합니다.</p></div></li>
				<li><span class="step_num" aria-hidden="true">04</span><div><h3>선정 평가 · 협약</h3><p>서면 · 발표 평가 뒤 마이페이지에서 결과를 확인하고 전자 협약을 맺습니다. 평균 3~4주가 걸립니다.</p></div></li>
			</ol>
		</div>
	</section>

	<section class="main_cta" aria-labelledby="cta_tit">
		<div class="inner cta_wrap">
			<div>
				<h2 id="cta_tit">어떤 지원사업이 맞는지 모르겠다면</h2>
				<p>기업지원팀 담당자가 업종 · 규모를 듣고 신청할 수 있는 사업을 골라 드립니다. 방문 · 전화 · 화상 상담 모두 됩니다.</p>
			</div>
			<div class="cta_btns">
				<a href="#" class="btn btn-dark" data-soon>지원 상담 예약<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="tel:0339124500" class="btn btn-line-light"><i class="icon-phone" aria-hidden="true"></i>033-912-4500</a>
			</div>
		</div>
	</section>
</main>

<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner">
		<div class="link_head"><h2 id="link_tit">관련기관</h2><p>누르면 새 창으로 열립니다.</p></div>
		<ul class="roll_list" data-org-list></ul>
	</div>
</section>
<%@ include file="/jsp/sian_18/include/footer.jsp" %>
</body>
</html>
