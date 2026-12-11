<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 10 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_10/include/head.jsp" %>
  <title>컴포넌트 모음 | 누리골목</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_10/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>누리골목 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_10/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 칩</a><a href="#u-map">상권 지도</a><a href="#u-ana">상권 분석</a><a href="#u-prg">지원사업 표</a><a href="#u-evt">행사 카드</a><a href="#u-cpn">쿠폰</a><a href="#u-post">게시판</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 칩 · 상태</h2><code>css/sian_10/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>방문 상담 예약 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
          <a class="btn btn_line" href="#" data-soon>지원사업 전체 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
          <button class="rnd_btn" type="button" aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          <a class="link_more" href="#" data-soon>더보기 <span><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="uic_row">
          <div class="chips" role="group" aria-label="예시 거르기"><button class="chip" type="button" aria-pressed="true">전체</button><button class="chip" type="button" aria-pressed="false">자금</button><button class="chip" type="button" aria-pressed="false">판로</button></div>
          <span class="dday dday_hot">D-2</span><span class="dday dday_open">접수 중</span><span class="dday dday_soon">접수 예정</span><span class="dday dday_end">마감</span>
        </div>
      </section>

      <section class="uic_sec" id="u-map" aria-labelledby="u-map-t">
        <div class="uic_lbl"><h2 id="u-map-t">상권 지도 · 골목 요약</h2><code>UI.initMap(.mapbox) · css .mapbox .pin .msum</code></div>
<div class="mapbox" data-ui-init="initMap">
          <div class="map" data-map>
            <svg class="map_art" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">
              <path class="map_river" d="M100 30 C 84 40, 86 58, 72 64 S 52 76, 46 100 L 60 100 C 64 84, 76 78, 86 72 S 98 52, 100 44 Z"/>
              <path class="map_road" d="M0 48 H100 M38 0 V100 M0 84 C 30 80, 50 90, 70 100 M12 0 C 18 30, 8 60, 22 100"/>
              <path class="map_lane" d="M0 22 H60 M52 0 V48 M24 48 V100 M38 66 H72 M66 48 V100 M0 64 H38"/>
            </svg>
            <div class="map_pins" data-pins></div>
            <p class="map_note" aria-hidden="true">누리시 중심 상권 · 2026년 11월</p>
          </div>
          <div class="msum" data-msum aria-live="polite"></div>
        </div>
        <code class="uic_code">&lt;div class="mapbox" data-ui-init="initMap"&gt; … &lt;div data-pins&gt;&lt;/div&gt; … &lt;div data-msum&gt;&lt;/div&gt;&lt;/div&gt;</code>
      </section>

      <section class="uic_sec" id="u-ana" aria-labelledby="u-ana-t">
        <div class="uic_lbl"><h2 id="u-ana-t">골목별 상권 분석 (짙은 바탕)</h2><code>UI.initAnaBox · css .dist_tabs .ana_panel .hbar</code></div>
        <div class="on_dark uic_dark" data-ui-init="initAnaBox">
          <div class="dist_tabs" role="tablist" aria-label="골목 선택">
            <button class="dist_tab" type="button" role="tab" id="atab-station" aria-selected="true" aria-controls="ana-panel" data-district="station">누리역 먹자골목</button>
            <button class="dist_tab" type="button" role="tab" id="atab-ginkgo" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="ginkgo">은행나무길 공방거리</button>
            <button class="dist_tab" type="button" role="tab" id="atab-market" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="market">누리전통시장</button>
            <button class="dist_tab" type="button" role="tab" id="atab-river" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="river">강변 카페거리</button>
            <button class="dist_tab" type="button" role="tab" id="atab-youth" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="youth">새터 청년몰</button>
            <button class="dist_tab" type="button" role="tab" id="atab-campus" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="campus">누리대학로</button>
        </div>
          <div class="ana_panel" id="ana-panel" role="tabpanel" aria-labelledby="atab-station" tabindex="0" data-ana></div>
        </div>
      </section>

      <section class="uic_sec" id="u-prg" aria-labelledby="u-prg-t">
        <div class="uic_lbl"><h2 id="u-prg-t">지원사업 표</h2><code>UI.programRow · css .prg (860px 이하 카드형)</code></div>
        <table class="prg" role="table">
          <caption class="blind">지원사업 예시</caption>
          <thead role="rowgroup"><tr role="row"><th scope="col" role="columnheader" class="prg_c1">구분</th><th scope="col" role="columnheader">사업명 · 주관</th><th scope="col" role="columnheader">지원 내용</th><th scope="col" role="columnheader" class="prg_c4">접수 기간</th><th scope="col" role="columnheader" class="prg_c5">상태</th></tr></thead>
          <tbody role="rowgroup" data-ui="programRow" data-mock="programs" data-limit="3"></tbody>
        </table>
        <code class="uic_code">&lt;tbody data-ui="programRow" data-mock="programs"&gt;&lt;/tbody&gt;</code>
      </section>

      <section class="uic_sec" id="u-evt" aria-labelledby="u-evt-t">
        <div class="uic_lbl"><h2 id="u-evt-t">축제 · 장터 카드 슬라이드</h2><code>UI.eventCard · UI.LISTS.events · css .evt</code></div>
        <div class="uic_row"><div class="sl_ctrl" data-target="u-event-rail"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전 행사"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음 행사"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-event-rail" data-list="events" aria-label="행사 목록 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        <code class="uic_code">&lt;div class="slider" id="…" data-list="events"&gt; → Kit.initSliders(UI.LISTS)</code>
      </section>

      <section class="uic_sec" id="u-cpn" aria-labelledby="u-cpn-t">
        <div class="uic_lbl"><h2 id="u-cpn-t">쿠폰</h2><code>UI.couponCard · UI.initCoupons · css .cpn</code></div>
        <ul class="cpn_list uic_cpn" data-ui="couponCard" data-mock="coupons" data-limit="4" data-ui-after="initCoupons"></ul>
        <code class="uic_code">&lt;ul data-ui="couponCard" data-mock="coupons" data-ui-after="initCoupons"&gt;&lt;/ul&gt;</code>
      </section>

      <section class="uic_sec" id="u-post" aria-labelledby="u-post-t">
        <div class="uic_lbl"><h2 id="u-post-t">게시판 한 줄</h2><code>UI.postItem · css .post_list .post</code></div>
        <ul class="post_list uic_post" data-ui="postItem" data-mock="notices"></ul>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_10/include/footer.jsp" %>
</body>
</html>
