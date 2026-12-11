<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 오시는 길 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>오시는 길 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/about/location/location.js" defer></script>
</head>
<body data-page="location" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/about/intro/about.jsp">기관소개</a></li><li><span aria-current="page">오시는 길</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>오시는 길</h1>
          <p class="sub_desc">한결시청에서 걸어서 7분, 한결역 3번 출구 바로 앞입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="기관소개 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/about/intro/about.jsp">기관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/about/location/location.jsp" aria-current="page">오시는 길</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="map-tit">
        <h2 class="blind" id="map-tit">약도</h2>
        <div class="map" role="img" aria-label="약도: 한결역 3번 출구에서 중앙로를 따라 북쪽으로 150m, 한결시민지원원 본관. 별관은 본관 뒤편.">
          <svg viewBox="0 0 1000 440" preserveAspectRatio="xMidYMid slice" aria-hidden="true">
            <rect width="1000" height="440" fill="#e9eef6"/>
            <path d="M0 300 C200 280 360 330 520 300 S820 250 1000 270 L1000 330 C820 310 700 360 520 360 S200 340 0 360 Z" fill="#cfe0f5"/>
            <path d="M0 210 H1000" stroke="#ffffff" stroke-width="34"/>
            <path d="M520 0 V440" stroke="#ffffff" stroke-width="30"/>
            <path d="M120 0 L260 440 M800 0 L760 440" stroke="#ffffff" stroke-width="16"/>
            <rect x="560" y="120" width="120" height="70" rx="6" fill="#10265a"/><rect x="560" y="60" width="80" height="50" rx="6" fill="#1b3a80"/>
            <rect x="380" y="110" width="110" height="80" rx="6" fill="#d5dceb"/><rect x="700" y="230" width="140" height="60" rx="6" fill="#d5dceb"/><rect x="300" y="235" width="160" height="50" rx="6" fill="#d5dceb"/>
            <circle cx="490" cy="232" r="16" fill="#2b56c8"/><text x="490" y="237" font-size="14" font-weight="800" fill="#fff" text-anchor="middle" font-family="sans-serif">3</text>
            <text x="300" y="200" font-size="16" fill="#5b6475" font-family="sans-serif">중앙로</text><text x="530" y="420" font-size="16" fill="#5b6475" font-family="sans-serif">한결대로</text>
            <text x="395" y="158" font-size="15" fill="#374151" font-family="sans-serif">한결시청</text><text x="720" y="266" font-size="15" fill="#374151" font-family="sans-serif">한결공원</text>
            <path d="M490 232 Q520 214 560 160" fill="none" stroke="#2251ff" stroke-width="4" stroke-dasharray="8 8"/>
          </svg>
          <p class="map_pin"><b>한결시민지원원 본관</b><i aria-hidden="true"></i></p>
        </div>
        <div class="map_act">
          <button class="btn btn_line btn_sm" type="button" data-copy-addr="한결시 중앙로 120">주소 복사</button>
          <a class="btn btn_line btn_sm" href="#" data-soon>지도 앱에서 열기</a>
        </div>
      </section>

      <section aria-labelledby="addr-tit">
        <h2 class="blk_tit" id="addr-tit">주소 · 연락처</h2>
        <dl class="kv">
          <div><dt>주소</dt><dd>(12345) 한결시 중앙로 120 한결시민지원원 (본관 · 별관)</dd></div>
          <div><dt>대표전화</dt><dd><a class="txt_num" href="tel:031-555-0120">031-555-0120</a> (평일 09:00–18:00)</dd></div>
          <div><dt>운영 시간</dt><dd>평일 09:00–21:00 · 토 09:00–18:00 · 일 · 공휴일 휴관</dd></div>
        </dl>
      </section>

      <section aria-labelledby="way-tit">
        <h2 class="blk_tit" id="way-tit">찾아오는 방법</h2>
        <ul class="ways">
          <li><h3><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M5 11h14M8 20l2-3M16 20l-2-3" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><circle cx="9" cy="14" r="1" fill="currentColor"/><circle cx="15" cy="14" r="1" fill="currentColor"/></svg>지하철</h3>
            <p><span class="line_no ln_1">1</span>한결역 3번 출구에서 중앙로 따라 150m (걸어서 2분)</p>
            <p><span class="line_no ln_2">2</span>시청앞역 1번 출구에서 600m (걸어서 8분)</p></li>
          <li><h3><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="4" width="16" height="13" rx="3" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M4 11h16M7 20v-3M17 20v-3" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>버스</h3>
            <p><span class="line_no ln_bus">간선</span>102, 240 · "한결시민지원원" 정류장 하차</p>
            <p><span class="line_no ln_bus2">지선</span>5512, 7016 · "한결역" 정류장 하차</p></li>
          <li><h3><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 16V11l2-5h10l2 5v5M5 16h14M5 16v2M19 16v2" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><circle cx="8" cy="13" r="1" fill="currentColor"/><circle cx="16" cy="13" r="1" fill="currentColor"/></svg>자가용 · 주차</h3>
            <p>본관 지하 주차장 (62면, 장애인 주차 6면)</p>
            <p>시설 이용자 3시간 무료, 이후 30분마다 500원</p></li>
        </ul>
      </section>

      <section aria-labelledby="floor-tit">
        <h2 class="blk_tit" id="floor-tit">층별 안내</h2>
        <div class="tbl_wrap"><table class="tbl">
          <caption class="blind">건물 · 층별 시설</caption>
          <thead><tr><th scope="col">건물</th><th scope="col">층</th><th scope="col">시설</th></tr></thead>
          <tbody>
            <tr><th scope="row" rowspan="5">본관</th><td>7층</td><td class="ta_left">전망 세미나실</td></tr>
            <tr><td>3층</td><td class="ta_left">대회의실 A · 소회의실 B · 시설운영팀</td></tr>
            <tr><td>2층</td><td class="ta_left">열린 작업실 · 공유오피스</td></tr>
            <tr><td>1층</td><td class="ta_left">안내 데스크 · 라운지 · 시설 예약 상담실</td></tr>
            <tr><td>지하 1층</td><td class="ta_left">주차장</td></tr>
            <tr><th scope="row" rowspan="3">별관</th><td>2층</td><td class="ta_left">다목적 강의실</td></tr>
            <tr><td>1층</td><td class="ta_left">한결홀 (대강당)</td></tr>
            <tr><td>지하 1층</td><td class="ta_left">스튜디오 2실 · 장비 대여 창구</td></tr>
          </tbody>
        </table></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
