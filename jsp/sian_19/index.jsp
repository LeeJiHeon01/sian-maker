<%-- 시안 19 메인 : 표지(큰 사진 + 이번 호 기사) → 방문 목적별 링크 → 이전 가능 기술 표 → 연구 성과(대표 하나 + 작은 사진 줄) → 산학 공고 큰 숫자 줄(진한 띠) → 시설 지그재그 → 담당자 + 상담 판 → 공지 → 협력 기관. 장치는 큰 숫자 · 지그재그 두 가지만 (SKILL 8-2-3) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_19/include/head.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_19/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_19/main.js"></script>
<title>가온대학교 산학협력단</title>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_19/include/header.jsp" %>
<main id="main_con" class="main_wrap">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner cover_wrap">
			<figure class="cover_photo">
				<img src="${pageContext.request.contextPath}/img/sian_19/cover-lab-team.jpg" alt="실험실에서 연구원 두 명이 분석 결과를 함께 보는 모습" width="1600" height="1067">
				<figcaption>화학공학과 차세대전지연구실 · 2026년 12월</figcaption>
			</figure>
			<div class="cover_side">
				<p class="cover_issue">가온 산학 리포트 <b>2026년 12월호</b></p>
				<h1 id="visual_tit">가온대학교 연구 성과를<br>기업 현장으로 잇는<br>산학협력 창구</h1>
				<ol class="issue_list" data-issue-list></ol>
			</div>
		</div>
	</section>

	<section class="main_pick" aria-labelledby="pick_tit">
		<div class="inner pick_wrap">
			<h2 id="pick_tit" class="pick_tit">어떤 일로 오셨나요?</h2>
			<div class="pick_btns" role="group" aria-label="방문 목적 고르기" data-pick>
				<button type="button" class="pick_btn" aria-pressed="true" data-key="biz">기업 담당자</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-key="res">교내 연구자</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-key="stu">학생 · 예비창업자</button>
			</div>
			<ul class="pick_list" data-pick-list aria-live="polite"></ul>
		</div>
	</section>

	<section class="main_tech" aria-labelledby="tech_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="tech_tit" class="main_tit">이전 가능 기술</h2>
				<p class="main_exp">기업이 실시권을 받아 쓸 수 있는 대학 보유 특허입니다. 지금 등록 특허 412건, 출원 186건이 있습니다 (11월 30일 기준).</p>
			</div>
			<div class="tech_filter" role="group" aria-label="분야로 거르기" data-tech-filter>
				<button type="button" class="pick_btn" aria-pressed="true" data-field="all">전체</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-field="AI · SW">AI · SW</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-field="소재 · 화학">소재 · 화학</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-field="기계 · 로봇">기계 · 로봇</button>
				<button type="button" class="pick_btn" aria-pressed="false" data-field="바이오">바이오</button>
			</div>
			<div class="tech_tb" tabindex="0" role="region" aria-label="이전 가능 기술 표, 좁은 화면에서는 줄마다 쌓아 보여 줍니다">
				<table class="tb_normal">
					<caption class="sr_only">이전 가능 기술 : 분야, 기술명, 특허, 이전 방식, 연구실</caption>
					<colgroup><col class="width15"><col><col class="width20"><col class="width10"><col class="width15"></colgroup>
					<thead><tr><th scope="col">분야</th><th scope="col">기술명</th><th scope="col">특허</th><th scope="col">이전 방식</th><th scope="col">연구실</th></tr></thead>
					<tbody data-tech-list></tbody>
				</table>
			</div>
			<p class="sec_more"><a href="#" class="link_more" data-soon>기술 전체 검색<i class="icon-arrow-right" aria-hidden="true"></i></a></p>
		</div>
	</section>

	<section class="main_story" aria-labelledby="story_tit">
		<div class="inner">
			<h2 id="story_tit" class="main_tit">연구 성과 이야기</h2>
			<div class="story_grid" data-story-list></div>
			<p class="sec_more"><a href="#" class="link_more" data-soon>성과 소식 더 보기<i class="icon-arrow-right" aria-hidden="true"></i></a></p>
		</div>
	</section>

	<section class="main_call" aria-labelledby="call_tit">
		<div class="inner">
			<div class="main_head row">
				<h2 id="call_tit" class="main_tit">산학 공고</h2>
				<a href="#" class="link_more" data-soon>공고 전체<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ol class="call_list" data-call-list></ol>
		</div>
	</section>

	<section class="main_fac" aria-labelledby="fac_tit">
		<div class="inner">
			<div class="main_head">
				<h2 id="fac_tit" class="main_tit">공동 이용 연구 시설</h2>
				<p class="main_exp">가족회사와 학생도 예약해 쓸 수 있습니다.</p>
			</div>
			<div class="fac_list" data-fac-list></div>
		</div>
	</section>

	<section class="main_contact" aria-labelledby="contact_tit">
		<div class="inner contact_wrap">
			<div class="contact_body">
				<h2 id="contact_tit" class="main_tit">업무별 담당자</h2>
				<dl class="contact_list" data-contact-list></dl>
			</div>
			<a href="#" class="contact_cta" data-soon>
				<span class="contact_label">기술 상담 신청</span>
				<strong>필요한 기술을 적어 주시면<br>맞는 연구실을 찾아 드립니다</strong>
				<span class="contact_meta">평균 3일 안에 회신 · 상담 비용 없음</span>
				<span class="btn btn-light">상담 신청하기<i class="icon-arrow-right" aria-hidden="true"></i></span>
			</a>
		</div>
	</section>

	<section class="main_notice" aria-labelledby="notice_tit">
		<div class="inner">
			<h2 id="notice_tit" class="main_tit">공지사항</h2>
			<div class="notice_wrap" data-notice></div>
			<p class="sec_more"><a href="#" class="link_more" data-soon>공지 전체<i class="icon-arrow-right" aria-hidden="true"></i></a></p>
		</div>
	</section>
</main>

<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner">
		<h2 id="link_tit" class="link_head">협력 기관</h2>
		<ul class="roll_list" data-org-list></ul>
	</div>
</section>
<%@ include file="/jsp/sian_19/include/footer.jsp" %>
</body>
</html>
