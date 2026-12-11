<%-- 시안 목록 : 전체 시안 / 메인 시안 두 묶음, 번호 · 사이트명 · 콘셉트 · 범위 · 링크 (첫 화면) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>시안 목록</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/sian-list.css">
</head>
<body class="sian_list_page">
<main class="sian_list_wrap">
	<div class="sian_list_top">
		<h1>시안 목록</h1>
		<p>번호를 골라 메인 화면 · 전체 화면 · 컴포넌트 모음을 확인합니다.</p>
	</div>

	<section class="sian_group">
		<h2 class="sian_group_tit">전체 시안 <span>메인 + 서브 화면까지 · 6개</span></h2>
		<ol class="sian_list">
			<li class="sian_item">
				<span class="sian_item_num">01</span>
				<div class="sian_item_info">
					<h3>가람시 평생학습관 <span class="sian_item_scope is_full">전체 화면 37</span></h3>
					<p>일정 · 달력형 · 벽돌색 · 원고지 칸 모티프 · 명조 제목</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a>
					<a href="${pageContext.request.contextPath}/jsp/sian_1/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">02</span>
				<div class="sian_item_info">
					<h3>가람시 평생학습관 2 <span class="sian_item_scope is_full">전체 화면 37</span></h3>
					<p>생활 · 사진형 · 남색 + 겨자색 · 둥근 판 · 큰 사진 중심</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp">사이트맵</a>
					<a href="${pageContext.request.contextPath}/jsp/sian_2/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">03</span>
				<div class="sian_item_info">
					<h3>다온시 소상공인 · 상권지원센터 <span class="sian_item_scope is_full">전체 화면 35</span></h3>
					<p>지도 · 공간형 · 짙은 초록 + 주황 · 직각 · 차양 줄무늬</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/help/sitemap/sitemap.jsp">사이트맵</a>
					<a href="${pageContext.request.contextPath}/jsp/sian_3/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">05</span>
				<div class="sian_item_info">
					<h3>한결시민지원원 <span class="sian_item_scope is_full">전체 화면</span></h3>
					<p>시설 · 장비 대관 · 딥 네이비 + 블루 · 예전 1번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_5/help/sitemap/sitemap.jsp">사이트맵</a>
					<a href="${pageContext.request.contextPath}/jsp/sian_5/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">06</span>
				<div class="sian_item_info">
					<h3>한결 AI 교육센터 <span class="sian_item_scope is_full">전체 화면</span></h3>
					<p>시민 AI · 코딩 교육 · 민트 + 그린 · 수강 신청 중심 · 예전 2번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_6/help/sitemap/sitemap.jsp">사이트맵</a>
					<a href="${pageContext.request.contextPath}/jsp/sian_6/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">17</span>
				<div class="sian_item_info">
					<h3>상권닥터 <span class="sian_item_scope is_full">메인 + 서브 11</span></h3>
					<p>프랜차이즈 양도 · 매물 · 이끼색 + 적갈 · 통합검색 포털 · 화면설계서 ver3.0 · 예전 13번 (12-09)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_17/ui.jsp">컴포넌트</a>
				</div>
			</li>
		</ol>
	</section>

	<section class="sian_group">
		<h2 class="sian_group_tit">메인 시안 <span>메인 화면만 · 15개</span></h2>
		<ol class="sian_list">
			<li class="sian_item">
				<span class="sian_item_num">04</span>
				<div class="sian_item_info">
					<h3>오르빗웍스 (ORBIT WORKS)</h3>
					<p>민간 B2B 기업 · 데이터 · 현황형 · 딥 네이비 + 일렉트릭 블루 · 궤도 선</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_4/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_4/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">07</span>
				<div class="sian_item_info">
					<h3>한빛AX혁신센터</h3>
					<p>제조 AX 지원 · 종이색 + 남보라 · 벤토 대시보드 · 예전 3번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_7/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_7/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">08</span>
				<div class="sian_item_info">
					<h3>새봄창업타운</h3>
					<p>창업 공간 · 크림 + 숲색 + 테라코타 · 층별 건물 · 예전 4번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_8/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_8/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">09</span>
				<div class="sian_item_info">
					<h3>프로토랩</h3>
					<p>시제품 제작 · 화이트 + 그래파이트 + 오렌지 · 견적 계산기 · 예전 5번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_9/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_9/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">10</span>
				<div class="sian_item_info">
					<h3>누리골목</h3>
					<p>지역 상권 · 흰색 + 청록 + 호박색 · 가게 찾기 지도 · 예전 6번 (11-22)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_10/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_10/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">11</span>
				<div class="sian_item_info">
					<h3>온누리청년정책센터 A</h3>
					<p>청년 정책 · 흰색 + 청람 · 조건으로 맞춤 정책 찾기 · 예전 7번 (11-23)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_11/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_11/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">12</span>
				<div class="sian_item_info">
					<h3>온누리청년정책센터 B</h3>
					<p>청년 정책 · 따뜻한 흰색 + 짙은 초록 · 사진 슬라이드 · 예전 8번 (11-23)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_12/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">13</span>
				<div class="sian_item_info">
					<h3>한빛시 청년창업지원센터 A</h3>
					<p>청년 창업 · 흰색 + 남색 · 행사 달력 · 공고 표 · 예전 9번 (11-29)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_13/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">14</span>
				<div class="sian_item_info">
					<h3>한빛시 청년창업지원센터 B</h3>
					<p>청년 창업 · 짙은 청록 · 사진 위 투명 헤더 · 창업 단계 계단 탭 · 예전 10번 (11-29)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_14/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_14/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">15</span>
				<div class="sian_item_info">
					<h3>한빛시 생활문화재단 A</h3>
					<p>생활문화 · 공연 · 미색 종이 + 와인 · 명조 제목 · 매거진형 · 예전 11번 (11-29)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_15/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">16</span>
				<div class="sian_item_info">
					<h3>한빛시 생활문화재단 B</h3>
					<p>생활문화 · 공연 · 라일락 회색 + 보라 · 동네 문화지도 · 예전 12번 (11-29)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_16/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_16/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">18</span>
				<div class="sian_item_info">
					<h3>동해산업진흥원</h3>
					<p>지역 중소기업 지원 · 정보 · 게시판형 · 놋쇠빛 황토 + 먹빛 · 벤토 비주얼 · 공고 현황표 (12-11)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_18/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_18/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">19</span>
				<div class="sian_item_info">
					<h3>가온대학교 산학협력단</h3>
					<p>대학 산학협력 · 매거진형 · 짙은 초록 + 직각 · 표지 + 이번 호 · 기술 표 (12-12)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_19/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_19/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">20</span>
				<div class="sian_item_info">
					<h3>해솔시 관광재단</h3>
					<p>축제 · 관광 · 생활 · 사진형 · 밤 바탕 + 자두색 · 세로 사진 아코디언 (12-12)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_20/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_20/ui.jsp">컴포넌트</a>
				</div>
			</li>
			<li class="sian_item">
				<span class="sian_item_num">21</span>
				<div class="sian_item_info">
					<h3>든든세이프</h3>
					<p>민간 소화기 제조사 · 단계 안내형 · 먹색 + 빨강 · 소화기 수량 계산 (12-12)</p>
				</div>
				<div class="sian_item_links">
					<a href="${pageContext.request.contextPath}/jsp/sian_21/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
					<a href="${pageContext.request.contextPath}/jsp/sian_21/ui.jsp">컴포넌트</a>
				</div>
			</li>
		</ol>
	</section>
</main>
</body>
</html>
