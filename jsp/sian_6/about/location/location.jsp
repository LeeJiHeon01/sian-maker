<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 교육장 · 오시는 길 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>교육장 · 오시는 길 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/about/location/location.js" defer></script>
</head>
<body data-page="location" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/about/intro/about.jsp">센터소개</a></li><li><span aria-current="page">교육장 · 오시는 길</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>교육장 · 오시는 길</h1>
          <p class="sub_desc">한결시 평생학습관 3–4층에 있어요. 엘리베이터는 정문 쪽에 있습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="센터소개 메뉴">
          <p class="snb_tit" aria-hidden="true">센터소개</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/about/intro/about.jsp">센터 소개 · 강사진<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/about/location/location.jsp" aria-current="page">교육장 · 오시는 길<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="loc" aria-labelledby="map-tit">
          <h2 class="blind" id="map-tit">약도</h2>
          <figure class="map">
            <svg viewBox="0 0 640 360" role="img" aria-labelledby="map-desc">
              <desc id="map-desc">배움로와 한결대로가 만나는 사거리 북동쪽에 평생학습관이 있고, 한결시청역 2번 출구에서 걸어서 5분 거리입니다.</desc>
              <rect class="map_land" width="640" height="360"/>
              <rect class="map_park" x="420" y="210" width="180" height="120" rx="18"/>
              <path class="map_road" d="M0 190h640M300 0v360"/>
              <path class="map_road2" d="M0 80h300M300 300h340"/>
              <path class="map_rail" d="M0 330L640 250"/>
              <circle class="map_st" cx="210" cy="318" r="12"/>
              <path class="map_walk" d="M214 306C240 260 280 220 330 160"/>
              <rect class="map_pin" x="320" y="96" width="120" height="76" rx="14"/>
              <text class="map_txt map_txt_b" x="380" y="132" text-anchor="middle">평생학습관</text>
              <text class="map_txt" x="380" y="154" text-anchor="middle">3–4층 센터</text>
              <text class="map_txt" x="24" y="178">배움로</text>
              <text class="map_txt" x="310" y="24">한결대로</text>
              <text class="map_txt" x="150" y="350">한결시청역 2번 출구</text>
              <text class="map_txt" x="510" y="276" text-anchor="middle">배움공원</text>
            </svg>
          </figure>
          <div class="loc_info">
            <dl class="kv">
              <div><dt>주소</dt><dd><span data-addr>(12345) 한결시 배움로 45, 한결시 평생학습관 3–4층</span> <button class="btn btn_sm btn_line" type="button" data-copy-addr>주소 복사</button></dd></div>
              <div><dt>상담 전화</dt><dd><a class="txt_num" href="tel:031-555-0240">031-555-0240</a></dd></div>
              <div><dt>운영 시간</dt><dd>평일 09:00 – 21:00 · 토 09:00 – 13:00 (일 · 공휴일 쉼)</dd></div>
            </dl>
          </div>
        </section>
        <section class="blk" aria-labelledby="way-tit">
          <h2 class="blk_tit" id="way-tit">오는 방법</h2>
          <ul class="ways">
            <li><b class="way_ic way_sub">지하철</b><p>한결선 <strong>한결시청역</strong> 2번 출구, 배움공원 쪽으로 걸어서 5분</p></li>
            <li><b class="way_ic way_bus">버스</b><p><strong>평생학습관 앞</strong> 정류장 — 간선 210 · 340, 마을 7</p></li>
            <li><b class="way_ic way_car">자가용</b><p>배움로 지하 주차장 입구 이용, 수강생 2시간 무료 (안내 데스크에서 차량 등록)</p></li>
          </ul>
        </section>
        <section class="blk" aria-labelledby="fl-tit">
          <h2 class="blk_tit" id="fl-tit">층별 안내</h2>
          <div class="tbl_wrap"><table class="tbl"><caption class="blind">층별 안내: 층, 시설</caption><thead><tr><th scope="col">층</th><th scope="col">시설</th></tr></thead><tbody><tr><th scope="row">4층</th><td class="ta_left">코딩랩 (30석) · 센터 사무실 · 상담실</td></tr><tr><th scope="row">3층</th><td class="ta_left">AI 실습실 (24석) · 세미나실 (16석) · 노트북 보관실</td></tr><tr><th scope="row">1층</th><td class="ta_left">평생학습관 안내 데스크 · 휠체어 대여 · 수유실</td></tr><tr><th scope="row">지하 1–2층</th><td class="ta_left">주차장 (수강생 2시간 무료)</td></tr></tbody></table></div>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
