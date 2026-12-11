<%-- 시안 목록 : 번호 · 사이트명 · 콘셉트 · 메인 · 컴포넌트 모음 링크 (첫 화면) --%>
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
		<p>번호를 골라 메인 화면과 컴포넌트 모음을 확인합니다.</p>
	</div>
	<ol class="sian_list">
		<li class="sian_item">
			<span class="sian_item_num">01</span>
			<div class="sian_item_info">
				<h2>가람시 평생학습관</h2>
				<p>일정 · 달력형 · 벽돌색 · 원고지 칸 모티프 · 명조 제목 · 전체 화면 37개</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">전체 화면 (사이트맵)</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">02</span>
			<div class="sian_item_info">
				<h2>가람시 평생학습관 2</h2>
				<p>생활 · 사진형 · 남색 + 겨자색 · 둥근 판 · 사진 20장 · 메인만</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_2/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">03</span>
			<div class="sian_item_info">
				<h2>다온시 소상공인 · 상권지원센터</h2>
				<p>지도 · 공간형 · 짙은 초록 + 주황 · 직각 · 차양 줄무늬 · 메인 + 서브 34개</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_3/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
<li class="sian_item">
			<span class="sian_item_num">04</span>
			<div class="sian_item_info">
				<h2>오르빗웍스 (ORBIT WORKS) 기업 홈페이지</h2>
				<p>데이터 · 현황형 · 딥 네이비 + 일렉트릭 블루 · 중간 모서리 · 궤도 선 · 메인만</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_4/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_4/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">05</span>
			<div class="sian_item_info">
				<h2>한결시민지원원</h2>
				<p>공공기관 톤 · 딥 네이비 + 블루 · 시설·장비 예약 중심 · 예전 시안 1번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_5/help/sitemap/sitemap.jsp">전체 화면 (사이트맵)</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_5/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">06</span>
			<div class="sian_item_info">
				<h2>한결 AI 교육센터</h2>
				<p>밝고 친근한 톤 · 민트 + 그린 · 시민 AI·코딩 교육 모집 · 수강 신청 중심 · 예전 시안 2번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_6/help/sitemap/sitemap.jsp">전체 화면 (사이트맵)</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_6/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">07</span>
			<div class="sian_item_info">
				<h2>한빛AX혁신센터</h2>
				<p>벤토 대시보드 톤 · 종이색 + 남보라 · 맞춤 지원사업 찾기 · 사업공고 목록 · 데이터 카탈로그 (제조 AX 지원센터) · 예전 시안 3번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_7/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_7/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">08</span>
			<div class="sian_item_info">
				<h2>새봄창업타운</h2>
				<p>따뜻한 동네 톤 · 크림 + 숲색 + 테라코타 · 층별 인터랙티브 건물 · 입주 요금 · 모임 신청 (창업 공간) · 예전 시안 4번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_8/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_8/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">09</span>
			<div class="sian_item_info">
				<h2>프로토랩</h2>
				<p>설계도 톤 · 화이트 + 그래파이트 + 오렌지 · 즉시 견적 계산기 · 공정 비교 · 장비 비교 (시제품 제작) · 예전 시안 5번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_9/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_9/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">10</span>
			<div class="sian_item_info">
				<h2>누리골목</h2>
				<p>골목 지도 톤 · 흰색 + 청록 + 호박색 점 · 가게 찾기 지도 · 상권 분석 · 지원사업 표 · 동네 쿠폰 (지역 상권 · 소상공인) · 예전 시안 6번 (2026-11-22)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_10/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_10/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">11</span>
			<div class="sian_item_info">
				<h2>온누리청년정책센터 A</h2>
				<p>청람 길잡이 · 흰색 + 진한 청색 · 조건으로 맞춤 정책 찾기 · 분야별 정책 표 · 공간 예약 현황 표 (청년 정책 플랫폼) · 예전 시안 7번 (2026-11-23)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_11/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_11/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">12</span>
			<div class="sian_item_info">
				<h2>온누리청년정책센터 B</h2>
				<p>초록 청년살이 · 따뜻한 흰색 + 짙은 초록 · 사진 슬라이드 · 청년공간 카드 · 이번 주 프로그램 요일 탭 (청년 정책 플랫폼) · 예전 시안 8번 (2026-11-23)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_12/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">13</span>
			<div class="sian_item_info">
				<h2>한빛시 청년창업지원센터 A</h2>
				<p>남색 공고판 · 흰색 + 남색 · 마감 · 행사 달력 비주얼 · 공고 표 · 공간 × 시간 예약 현황 표 (청년 창업 지원) · 예전 시안 9번 (2026-11-29)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_13/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">14</span>
			<div class="sian_item_info">
				<h2>한빛시 청년창업지원센터 B</h2>
				<p>청록 창업 계단 · 사진 위 투명 헤더 + 짙은 청록 · 창업 단계 계단 탭 · 공고 타임라인 · 펼치는 공간 사진 (청년 창업 지원) · 예전 시안 10번 (2026-11-29)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_14/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_14/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">15</span>
			<div class="sian_item_info">
				<h2>한빛시 생활문화재단 A</h2>
				<p>와인 막 문화 월보 · 미색 종이 + 짙은 와인 + 명조 제목 · 제호 가운데 헤더 · 공연 큰 날짜 줄 · 행사 달력 · 매거진 모자이크 (생활문화 · 공연 · 대관) · 예전 시안 11번 (2026-11-29)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_15/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">16</span>
			<div class="sian_item_info">
				<h2>한빛시 생활문화재단 B</h2>
				<p>보라 동네 문화지도 · 라일락 회색 + 짙은 보라 + 넓은 고딕 · 센터 고르기 줄 · 지도 핀 비주얼 · 주간 타임라인 · 층 도면 공간 고르기 (생활문화 · 공연 · 대관) · 예전 시안 12번 (2026-11-29)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_16/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_16/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
		<li class="sian_item">
			<span class="sian_item_num">17</span>
			<div class="sian_item_info">
				<h2>상권닥터</h2>
				<p>이끼색 상권 진찰판 · 위 짙은 이끼 검색 판 + 아래 밝은 바탕 + 적갈 가격 숫자 · 큰 통합검색 + 순위 줄 걸침 · 세로 머리 추천 매물 · 맥박 선 모티프 (프랜차이즈 양도 · 부동산 매물, 화면설계서 ver3.0) · 예전 시안 13번 (2026-12-09)</p>
			</div>
			<div class="sian_item_links">
				<a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp">메인<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<a href="${pageContext.request.contextPath}/jsp/sian_17/ui.jsp">컴포넌트 모음</a>
			</div>
		</li>
	</ol>
</main>
</body>
</html>
