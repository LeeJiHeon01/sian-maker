<%-- 시안 4 메인 : 전면 사진 비주얼(큰 제목 · 진행 막대) → 핵심 사업영역(엇갈린 세로 사진) → 기업 경쟁력(세로 머리 + 큰 숫자 · 진한 띠) → 주요 프로젝트(크기 대비) → 고객사(선 칸 로고) → 문의하기(파랑 판 + 걸친 폼) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_4/include/head.jsp" %>
<title>오르빗웍스 ORBIT WORKS | 스마트팩토리 · 산업 자동화 솔루션</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_4/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_4/main.js"></script>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_4/include/header.jsp" %>
<main id="main_con">

	<section class="main_visual" aria-labelledby="visual_tit" id="visual">
		<div class="visual_slides">
			<figure class="visual_slide on"><img class="visual_img" src="${pageContext.request.contextPath}/img/sian_4/visual-robot-arm.jpg" alt="푸른 조명 아래 검사 셀 안에서 움직이는 로봇 팔" width="1920" height="1280" fetchpriority="high"></figure>
			<figure class="visual_slide" aria-hidden="true"><img class="visual_img" src="${pageContext.request.contextPath}/img/sian_4/visual-robot-line.jpg" alt="주황색 산업용 로봇이 늘어선 조립 라인" width="1920" height="1280" loading="lazy"></figure>
			<figure class="visual_slide" aria-hidden="true"><img class="visual_img" src="${pageContext.request.contextPath}/img/sian_4/visual-car-body.jpg" alt="로봇 사이로 지나가는 자동차 차체" width="1920" height="967" loading="lazy"></figure>
		</div>
		<span class="visual_orbit" aria-hidden="true"></span>
		<div class="inner visual_txt">
			<p class="visual_eyebrow">ORBIT WORKS · 스마트팩토리 및 산업 자동화 솔루션</p>
			<h1 id="visual_tit" class="visual_tit">기술의 혁신으로<br>산업의 내일을<br><em>설계합니다.</em></h1>
			<p class="visual_exp">데이터와 자동화 기술을 연결하여 더 효율적이고 지속 가능한 산업 환경을 만들어갑니다.</p>
			<div class="visual_btns">
				<a href="#business" class="btn btn-primary">솔루션 알아보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="#contact" class="btn btn-line-light">프로젝트 문의</a>
			</div>
		</div>
		<div class="inner visual_ctrl" role="group" aria-label="비주얼 사진 넘기기">
			<p class="visual_count"><b id="visual_cur">01</b><span aria-hidden="true">/</span><span class="sr_only">전체</span>03</p>
			<ul class="visual_segs">
				<li><button type="button" class="visual_seg on" aria-current="true" data-go="0" aria-label="비전 검사 로봇 셀"><span class="seg_bar"><span></span></span><span class="seg_txt">비전 검사 로봇 셀</span></button></li>
				<li><button type="button" class="visual_seg" data-go="1" aria-label="용접 · 이송 로봇 라인"><span class="seg_bar"><span></span></span><span class="seg_txt">용접 · 이송 로봇 라인</span></button></li>
				<li><button type="button" class="visual_seg" data-go="2" aria-label="차체 조립 자동화 라인"><span class="seg_bar"><span></span></span><span class="seg_txt">차체 조립 자동화 라인</span></button></li>
			</ul>
			<button type="button" class="visual_stop" id="visual_stop" aria-pressed="false" aria-label="자동 넘김 멈춤"><i class="icon-pause" aria-hidden="true"></i></button>
		</div>
	</section>

	<section class="main_biz" id="business" aria-labelledby="biz_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">BUSINESS AREA</p>
					<h2 id="biz_tit" class="sec_tit">핵심 사업영역</h2>
					<p class="sec_exp">라인 설계부터 검사 · 로봇 · 데이터까지 한 팀이 맡아 구축합니다.</p>
				</div>
				<a href="#" data-soon class="more_link">사업영역 전체 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ul class="biz_cols" id="biz_cols"></ul>
		</div>
	</section>

	<section class="main_power dark_sec" aria-labelledby="power_tit">
		<div class="inner power_board">
			<div class="power_head">
				<p class="sec_eyebrow">WHY ORBIT WORKS</p>
				<h2 id="power_tit" class="sec_tit">기업 경쟁력</h2>
				<p class="sec_exp">숫자는 모두 실제로 구축한 라인에서 잰 값이며, 기준 시점을 같이 적었습니다.</p>
				<a href="#" data-soon class="btn btn-line-light sm">구축사례 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ol class="power_list" id="power_list" data-reveal></ol>
		</div>
	</section>

	<section class="main_pj" aria-labelledby="pj_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">PROJECTS</p>
					<h2 id="pj_tit" class="sec_tit">주요 프로젝트</h2>
					<p class="sec_exp">업종별로 구축한 라인과 도입 뒤 달라진 수치를 확인합니다.</p>
				</div>
				<a href="#" data-soon class="more_link">구축사례 전체 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="pj_board" id="pj_board"></div>
		</div>
	</section>

	<section class="main_client" aria-labelledby="client_tit">
		<div class="inner client_wrap">
			<div class="client_head">
				<p class="sec_eyebrow">CLIENTS</p>
				<h2 id="client_tit" class="sec_tit">고객사</h2>
				<p class="sec_exp">자동차 · 2차전지 · 반도체 · 식품 등 제조기업 140여 곳이 오르빗웍스가 구축한 라인을 운영합니다.</p>
				<p class="client_note">2025년 12월 기준 · 일부 고객사</p>
			</div>
			<ul class="client_list" id="client_list" aria-label="고객사 로고"></ul>
		</div>
	</section>

	<section class="main_contact" id="contact" aria-labelledby="contact_tit">
		<div class="inner">
			<div class="contact_board">
				<div class="contact_info">
					<p class="sec_eyebrow">CONTACT</p>
					<h2 id="contact_tit" class="sec_tit">프로젝트 문의</h2>
					<p class="sec_exp">생산 품목과 라인 현황을 남기면 담당 엔지니어가 2영업일 안에 연락드립니다.</p>
					<ol class="contact_steps">
						<li><b>01</b>문의 접수</li>
						<li><b>02</b>현장 진단 (무료)</li>
						<li><b>03</b>구축 제안 · 견적</li>
					</ol>
					<dl class="contact_dl">
						<div><dt>대표 전화</dt><dd><a href="tel:03180402700">031-8040-2700</a></dd></div>
						<div><dt>이메일</dt><dd><a href="mailto:sales@orbitworks.example">sales@orbitworks.example</a></dd></div>
						<div><dt>상담 시간</dt><dd>평일 08:30 ~ 18:00</dd></div>
					</dl>
					<a href="#" data-soon class="file_btn"><i class="icon-download" aria-hidden="true"></i>회사소개서 내려받기 <small>PDF · 4.2MB</small></a>
				</div>
				<div class="contact_card">
					<form class="contact_form" id="contact_form" novalidate>
						<h3>문의 남기기</h3>
						<p class="form_exp"><em>*</em> 표시는 꼭 입력할 칸입니다.</p>
						<div class="form_row">
							<div class="form_group"><label class="form_label" for="cf_company">회사명<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="cf_company" name="company" class="form_control" required maxlength="50" autocomplete="organization"></div>
							<div class="form_group"><label class="form_label" for="cf_name">담당자명<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="text" id="cf_name" name="name" class="form_control" required maxlength="20" autocomplete="name"></div>
						</div>
						<div class="form_row">
							<div class="form_group"><label class="form_label" for="cf_tel">연락처<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="tel" id="cf_tel" name="tel" class="form_control" required data-check="tel" placeholder="031-123-4567" autocomplete="tel"></div>
							<div class="form_group"><label class="form_label" for="cf_email">이메일<em aria-hidden="true">*</em><span class="sr_only">필수</span></label><input type="email" id="cf_email" name="email" class="form_control" required data-check="email" placeholder="name@company.co.kr" autocomplete="email"></div>
						</div>
						<fieldset class="form_group">
							<legend class="form_label">관심 분야<em aria-hidden="true">*</em><span class="sr_only">필수</span></legend>
							<div class="pick_group" id="cf_interest"></div>
						</fieldset>
						<div class="form_group"><label class="form_label" for="cf_msg">문의 내용</label><textarea id="cf_msg" name="msg" class="form_control" maxlength="1000" placeholder="생산 품목, 라인 수, 원하는 구축 시기를 적어 주시면 더 빠르게 안내합니다."></textarea></div>
						<div class="form_group agree_row">
							<label class="designChk"><input type="checkbox" id="cf_agree" name="agree" required data-label="개인정보 수집 · 이용"><span class="chk_box"><i class="icon-check" aria-hidden="true"></i></span><span>개인정보 수집 · 이용에 동의합니다. <em>(필수)</em></span></label>
							<details class="agree_more"><summary>내용 보기</summary><p>수집 항목: 회사명 · 담당자명 · 연락처 · 이메일 / 목적: 프로젝트 문의 답변 / 보관: 답변 완료 후 1년</p></details>
						</div>
						<button type="submit" class="btn btn-primary btn_submit">문의 보내기<i class="icon-arrow-right" aria-hidden="true"></i></button>
					</form>
					<div class="contact_done" id="contact_done" tabindex="-1" hidden>
						<span class="done_icon"><i class="icon-circle-check" aria-hidden="true"></i></span>
						<h3>문의가 접수되었습니다</h3>
						<p>접수번호 <b id="done_no">OW-2612-0418</b></p>
						<p>담당 엔지니어가 2영업일 안에 남겨 주신 연락처로 연락드립니다.</p>
						<button type="button" class="btn btn-dark sm" id="done_again">새 문의 작성</button>
					</div>
				</div>
			</div>
		</div>
	</section>

</main>
<%@ include file="/jsp/sian_4/include/footer.jsp" %>
</body>
</html>
