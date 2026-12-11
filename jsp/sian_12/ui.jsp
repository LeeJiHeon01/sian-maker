<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 12 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_12/include/head.jsp" %>
  <title>컴포넌트 모음 | 온누리청년정책센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_12/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>온누리청년정책센터(시안 12) 메인에 쓰인 조각입니다. 새 화면을 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_12/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼</a><a href="#u-hero">사진 슬라이드</a><a href="#u-spc">공간 카드</a><a href="#u-week">요일 탭</a><a href="#u-prg">지원사업</a><a href="#u-news">소식 · 공지</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 상태</h2><code>css/sian_12/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>온라인 신청 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          <a class="btn btn_line" href="#" data-soon>공고문 보기</a>
          <a class="btn btn_sm btn_hot" href="#" data-soon>신청</a>
          <button class="arw_btn" type="button" aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          <a class="link_more" href="#" data-soon>전체 보기 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          <span class="dd dd_hot txt_num">D-3</span><span class="dd dd_open">접수 중</span><span class="dd dd_end">마감</span>
        </div>
      </section>

      <section class="uic_sec" id="u-hero" aria-labelledby="u-hero-t">
        <div class="uic_lbl"><h2 id="u-hero-t">사진 슬라이드 (자동 넘김 + 정지)</h2><code>UI.initHero · css .hsl</code></div>
        <div class="hsl" data-ui-init="initHero">
          <div class="swiper"><div class="swiper-wrapper" data-hero-list></div></div>
          <div class="hsl_ctrl">
            <p class="hsl_cnt txt_num" aria-hidden="true"><b data-hcur>01</b><span data-htot>03</span></p>
            <p class="hsl_bar" aria-hidden="true"><span></span></p>
            <button class="hsl_btn" type="button" data-hprev aria-label="이전 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="hsl_btn" type="button" data-htoggle aria-label="자동 넘김 정지"><svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg><svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6 4v10l8-5z" fill="currentColor"/></svg></button>
            <button class="hsl_btn" type="button" data-hnext aria-label="다음 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </div>
      </section>

      <section class="uic_sec" id="u-spc" aria-labelledby="u-spc-t">
        <div class="uic_lbl"><h2 id="u-spc-t">청년공간 카드 슬라이드</h2><code>UI.spaceCard · UI.LISTS.spaces · css .spc_card</code></div>
        <div class="uic_row mb_16"><div class="sl_ctrl" data-target="u-space-rail"><button class="arw_btn" type="button" data-prev aria-label="이전 공간"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M14 9H4M8 4.5L3.5 9 8 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p><button class="arw_btn" type="button" data-next aria-label="다음 공간"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-space-rail" data-list="spaces" aria-label="청년공간 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
      </section>

      <section class="uic_sec" id="u-week" aria-labelledby="u-week-t">
        <div class="uic_lbl"><h2 id="u-week-t">요일 탭 + 프로그램 줄 (짙은 바탕)</h2><code>UI.initWeekBox · css .days .wk_item</code></div>
        <div class="on_dark uic_dark" data-ui-init="initWeekBox">
          <div class="days" role="tablist" aria-label="요일 선택"></div>
          <div class="wk_pn" id="week-panel" role="tabpanel" tabindex="0" aria-live="polite"></div>
        </div>
      </section>

      <section class="uic_sec" id="u-prg" aria-labelledby="u-prg-t">
        <div class="uic_lbl"><h2 id="u-prg-t">지원사업 큰 카드 · 목록 줄</h2><code>UI.programLead · UI.programRow · css .lead .prow</code></div>
        <div class="uic_row">
          <div class="w_full" data-ui="programLead" data-mock="programs" data-ui-single></div>
        </div>
        <ul class="mt_24" data-ui="programRow" data-mock="programs" data-limit="3"></ul>
      </section>

      <section class="uic_sec" id="u-news" aria-labelledby="u-news-t">
        <div class="uic_lbl"><h2 id="u-news-t">소식 카드 · 공지 한 줄 · 자주 찾는 서비스</h2><code>UI.storyCard · UI.noticeItem · UI.quickItem</code></div>
        <ul class="sto_list" data-ui="storyCard" data-mock="stories" data-limit="3"></ul>
        <ul class="mt_24" data-ui="noticeItem" data-mock="notices" data-limit="3"></ul>
        <nav class="qk mt_24" aria-label="자주 찾는 서비스 예시"><p class="qk_tit">자주 찾는 서비스</p><ul class="qk_list" data-ui="quickItem" data-mock="quick"></ul></nav>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_12/include/footer.jsp" %>
</body>
</html>
