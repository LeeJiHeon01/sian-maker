<%-- 시안 3 메인 : 두 톤 지도 비주얼 → 바로가기 → 지원사업 현황표 → 정책자금 → 골목 이야기 → 교육 · 컨설팅(진한 띠) → 성공 가게 → 상담 예약 판 → 알림 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/main.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/main.js"></script>
</head>
<body data-page="main" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">

	<section class="main_visual" aria-labelledby="visual_tit">
		<div class="inner visual_board">
			<div class="visual_txt">
				<p class="sec_eyebrow">다온시 소상공인 · 상권지원센터</p>
				<h1 id="visual_tit" class="visual_tit">다온시 골목 가게의<br><em>자금 · 교육 · 상권 정보</em><br>지원 창구</h1>
				<p class="visual_exp">지원사업 공고 · 정책자금 · 경영 교육 · 1:1 컨설팅 · 가게 찾기 지도</p>
				<form class="visual_search" role="search" action="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp">
					<label for="visual_q" class="sr_only">가게 · 골목 · 지원사업 찾기</label>
					<input type="search" id="visual_q" name="q" placeholder="가게 이름, 골목, 지원사업으로 찾기">
					<button type="submit"><i class="icon-search" aria-hidden="true"></i>찾기</button>
				</form>
				<div class="map_chips" id="map_chips" role="group" aria-label="지도에 보일 업종 고르기"></div>
			</div>
			<div class="visual_map">
				<div class="map_board" role="group" aria-label="다온시 골목 가게 지도">
					<span class="map_area a1">물빛골목</span>
					<span class="map_area a2">다온시장 2길</span>
					<span class="map_area a3">역전 뒷길</span>
					<span class="map_road r1"><span>장터로</span></span>
					<span class="map_road r2"><span>물빛로</span></span>
					<span class="map_road r3"><span>역전로</span></span>
					<span class="map_river" aria-hidden="true"></span>
					<div class="map_pins" id="map_pins"></div>
				</div>
				<div class="shop_card" id="shop_card" aria-live="polite"></div>
			</div>
		</div>
	</section>

	<section class="main_quick" aria-labelledby="quick_tit">
		<div class="inner">
			<h2 id="quick_tit" class="sr_only">자주 찾는 메뉴</h2>
			<ul class="quick_list">
				<li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp"><b>01</b><span><strong>지원사업 공고</strong><small>접수 중 4건 · 12.15 마감 임박</small></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp"><b>02</b><span><strong>정책자금 상담</strong><small>최대 1억 원 · 연 1.8%부터</small></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp"><b>03</b><span><strong>1:1 컨설팅 예약</strong><small>이번 주 빈 시간 6개</small></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp"><b>04</b><span><strong>상권 분석</strong><small>골목 12곳 유동인구 · 빈 점포</small></span></a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/apply/myApply.jsp"><b>05</b><span><strong>신청 내역 조회</strong><small>로그인 뒤 확인</small></span></a></li>
			</ul>
		</div>
	</section>

	<section class="main_biz" aria-labelledby="biz_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">지원사업 공고</p>
					<h2 id="biz_tit" class="main_tit">지금 접수하는 <em>지원사업</em></h2>
					<p class="main_exp">마감이 가까운 순서입니다. 신청서 작성은 센터 상담사가 같이 봐 드립니다.</p>
				</div>
				<a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp" class="link_more">공고 모두 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<div class="biz_wrap" tabindex="0" role="region" aria-label="지원사업 공고 표, 옆으로 밀어 볼 수 있습니다">
				<table class="biz_tb">
					<caption class="sr_only">접수 중인 지원사업: 분야, 사업명, 지원 내용, 대상, 마감</caption>
					<colgroup>
						<col class="width10">
						<col>
						<col class="width20">
						<col class="width20">
						<col class="width10">
					</colgroup>
					<thead>
						<tr>
							<th scope="col">분야</th>
							<th scope="col">사업명</th>
							<th scope="col">지원 내용</th>
							<th scope="col">대상</th>
							<th scope="col" class="tar">마감</th>
						</tr>
					</thead>
					<tbody id="biz_rows"></tbody>
				</table>
			</div>
		</div>
	</section>

	<section class="main_fund" aria-labelledby="fund_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">정책자금</p>
					<h2 id="fund_tit" class="main_tit">가게 사정에 맞는 <em>정책자금</em> 네 가지</h2>
					<p class="main_exp">다온시 신용보증재단과 같이 운영합니다. 금리는 2026년 12월 기준입니다.</p>
				</div>
			</div>
			<div class="fund_con" data-reveal>
				<div class="fund_tabs" id="fund_tabs" role="tablist" aria-label="정책자금 고르기" aria-orientation="vertical"></div>
				<div class="fund_panels" id="fund_panels"></div>
			</div>
		</div>
	</section>

	<section class="main_alley" aria-labelledby="alley_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">골목상권 이야기</p>
					<h2 id="alley_tit" class="main_tit">다온시 <em>골목 세 곳</em>의 오늘</h2>
					<p class="main_exp">2026년 3분기 상권 분석 자료입니다.</p>
				</div>
				<a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp" class="link_more">골목 모두 보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ul class="alley_list" id="alley_list"></ul>
		</div>
	</section>

	<section class="main_edu" aria-labelledby="edu_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">교육 · 컨설팅</p>
					<h2 id="edu_tit" class="main_tit">12월 교육 · 컨설팅 일정</h2>
					<p class="main_exp">모두 무료입니다. 가게 문을 닫는 시간에 맞춰 저녁 반도 엽니다.</p>
				</div>
				<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp" class="link_more">전체 일정<i class="icon-arrow-right" aria-hidden="true"></i></a>
			</div>
			<ol class="edu_line" id="edu_line"></ol>
		</div>
	</section>

	<section class="main_story" aria-labelledby="story_tit">
		<div class="inner">
			<div class="sec_head">
				<div>
					<p class="sec_eyebrow">지원받은 가게</p>
					<h2 id="story_tit" class="main_tit">지원 뒤 <em>달라진 가게</em></h2>
					<p class="main_exp">센터 지원을 받은 사장님들이 직접 전한 이야기입니다.</p>
				</div>
			</div>
			<div class="story_mosaic" id="story_mosaic" data-reveal></div>
		</div>
	</section>

	<section class="main_consult" aria-labelledby="consult_tit">
		<div class="inner">
			<div class="consult_board">
				<div class="consult_txt">
					<p class="sec_eyebrow">1:1 경영 컨설팅</p>
					<h2 id="consult_tit" class="main_tit">세무 · 마케팅 · 매장 동선,<br>전문가와 한 시간 상담</h2>
					<p class="main_exp">한 사람이 한 해에 세 번까지 무료로 받을 수 있습니다.</p>
					<ul aria-label="상담 분야">
						<li>세무 · 노무</li>
						<li>온라인 판매</li>
						<li>매장 진열 · 동선</li>
						<li>폐업 · 재기</li>
					</ul>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp" class="btn btn-light"><span>상담 예약하기</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></a>
				</div>
				<div class="slot_card">
					<h3>이번 주 빈 시간 <small>12.14 ~ 12.18</small></h3>
					<ul class="slot_list" id="slot_list"></ul>
				</div>
			</div>
		</div>
	</section>

	<section class="main_board" aria-labelledby="board_tit">
		<div class="inner">
			<h2 id="board_tit" class="sr_only">알림</h2>
			<div class="board_cols">
				<section aria-labelledby="bd_1"><h3 id="bd_1">공지사항<a href="${pageContext.request.contextPath}/jsp/sian_3/community/notice/noticeList.jsp" aria-label="공지사항 더보기"><i class="icon-plus" aria-hidden="true"></i></a></h3><ul class="board_list" id="notice_list"></ul></section>
				<section aria-labelledby="bd_2"><h3 id="bd_2">자료실<a href="${pageContext.request.contextPath}/jsp/sian_3/community/archive/archiveList.jsp" aria-label="자료실 더보기"><i class="icon-plus" aria-hidden="true"></i></a></h3><ul class="board_list" id="file_list"></ul></section>
				<section aria-labelledby="bd_3"><h3 id="bd_3">자주 묻는 질문<a href="${pageContext.request.contextPath}/jsp/sian_3/community/faq/faq.jsp" aria-label="자주 묻는 질문 더보기"><i class="icon-plus" aria-hidden="true"></i></a></h3><ul class="board_list" id="faq_list"></ul></section>
			</div>
		</div>
	</section>

</main>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>
