<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  화면 시안 목록 (테스트용 첫 화면)
  새 시안을 추가하면 아래 sians 배열에 한 줄만 추가한다.
  { 번호, 사이트명, 컨셉 설명, 경로, 수정일 }
--%>
<%
  String ctx = request.getContextPath();
  String[][] sians = {
    { "01", "한결시민지원원", "공공기관 톤 · 딥 네이비 + 블루 · 시설·장비 예약 중심", "/jsp/sian_1/index.jsp", "2026-11-22" },
    { "02", "한결 AI 교육센터", "밝고 친근한 톤 · 민트 + 그린 · 시민 AI·코딩 교육 모집 · 수강 신청 중심", "/jsp/sian_2/index.jsp", "2026-11-22" },
    { "03", "한빛AX혁신센터", "벤토 대시보드 톤 · 종이색 + 남보라 · 맞춤 지원사업 찾기 · 사업공고 목록 · 데이터 카탈로그 (제조 AX 지원센터)", "/jsp/sian_3/index.jsp", "2026-11-22" },
    { "04", "새봄창업타운", "따뜻한 동네 톤 · 크림 + 숲색 + 테라코타 · 층별 인터랙티브 건물 · 입주 요금 · 모임 신청 (창업 공간)", "/jsp/sian_4/index.jsp", "2026-11-22" },
    { "05", "프로토랩", "설계도 톤 · 화이트 + 그래파이트 + 오렌지 · 즉시 견적 계산기 · 공정 비교 · 장비 비교 (시제품 제작)", "/jsp/sian_5/index.jsp", "2026-11-22" },
    { "06", "누리골목", "골목 지도 톤 · 흰색 + 청록 + 호박색 점 · 가게 찾기 지도 · 상권 분석 · 지원사업 표 · 동네 쿠폰 (지역 상권 · 소상공인)", "/jsp/sian_6/index.jsp", "2026-11-22" },
    { "07", "온누리청년정책센터 A", "청람 길잡이 · 흰색 + 진한 청색 · 조건으로 맞춤 정책 찾기 · 분야별 정책 표 · 공간 예약 현황 표 (청년 정책 플랫폼)", "/jsp/sian_7/index.jsp", "2026-11-23" },
    { "08", "온누리청년정책센터 B", "초록 청년살이 · 따뜻한 흰색 + 짙은 초록 · 사진 슬라이드 · 청년공간 카드 · 이번 주 프로그램 요일 탭 (청년 정책 플랫폼)", "/jsp/sian_8/index.jsp", "2026-11-23" },
    { "09", "한빛시 청년창업지원센터 A", "남색 공고판 · 흰색 + 남색 · 마감 · 행사 달력 비주얼 · 공고 표 · 공간 × 시간 예약 현황 표 (청년 창업 지원)", "/jsp/sian_9/index.jsp", "2026-11-29" },
    { "10", "한빛시 청년창업지원센터 B", "청록 창업 계단 · 사진 위 투명 헤더 + 짙은 청록 · 창업 단계 계단 탭 · 공고 타임라인 · 펼치는 공간 사진 (청년 창업 지원)", "/jsp/sian_10/index.jsp", "2026-11-29" },
    { "11", "한빛시 생활문화재단 A", "와인 막 문화 월보 · 미색 종이 + 짙은 와인 + 명조 제목 · 제호 가운데 헤더 · 공연 큰 날짜 줄 · 행사 달력 · 매거진 모자이크 (생활문화 · 공연 · 대관)", "/jsp/sian_11/index.jsp", "2026-11-29" },
    { "12", "한빛시 생활문화재단 B", "보라 동네 문화지도 · 라일락 회색 + 짙은 보라 + 넓은 고딕 · 센터 고르기 줄 · 지도 핀 비주얼 · 주간 타임라인 · 층 도면 공간 고르기 (생활문화 · 공연 · 대관)", "/jsp/sian_12/index.jsp", "2026-11-29" },
    { "13", "상권닥터", "이끼색 상권 진찰판 · 위 짙은 이끼 검색 판 + 아래 밝은 바탕 + 적갈 가격 숫자 · 큰 통합검색 + 순위 줄 걸침 · 세로 머리 추천 매물 · 맥박 선 모티프 (프랜차이즈 양도 · 부동산 매물, 화면설계서 ver3.0)", "/jsp/sian_13/index.jsp", "2026-12-09" },
  };
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>화면 시안 목록</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
  <link rel="stylesheet" href="<%= ctx %>/css/common/sian-list.css">
</head>
<body>
  <main class="wrap">
    <p class="eyebrow">Design Drafts</p>
    <h1>화면 시안 목록</h1>
    <p class="desc">시안을 눌러 메인 화면을 확인하세요. 각 시안 화면 왼쪽 아래 버튼으로 이 목록에 돌아올 수 있습니다.</p>

    <div class="card">
      <table>
        <caption class="blind">시안 번호, 사이트명, 컨셉, 경로(메인 · 컴포넌트 모음), 수정일</caption>
        <thead>
          <tr>
            <th scope="col">시안</th>
            <th scope="col">사이트명 · 컨셉</th>
            <th scope="col">경로</th>
            <th scope="col">수정일</th>
            <th scope="col"><span class="blind">보기</span></th>
          </tr>
        </thead>
        <tbody>
          <% for (String[] s : sians) { %>
          <tr>
            <td class="no">No.<%= s[0] %></td>
            <td><div class="name"><%= s[1] %></div><div class="concept"><%= s[2] %></div></td>
            <td class="path"><a href="<%= ctx + s[3] %>"><%= s[3] %></a><a class="path_ui" href="<%= ctx + s[3].replace("index.jsp", "ui.jsp") %>">컴포넌트 모음</a></td>
            <td class="date"><%= s[4] %></td>
            <td class="go"><a href="<%= ctx + s[3] %>" aria-label="시안 <%= s[0] %> <%= s[1] %> 보기">보기 →</a></td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>

    <p class="tip">공통 코드: <code>css/common</code> · <code>js/common</code> (모든 시안이 같이 씀) / 시안별: <code>jsp · css · js/sian_N</code>. 새 시안은 기존 시안 폴더 3개를 복사해 <code>tokens.css</code>부터 바꾸고, 이 파일 목록에 한 줄을 추가하세요.</p>
  </main>/
</body>
</html>
