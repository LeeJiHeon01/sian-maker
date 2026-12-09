<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 4 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_4/include/head.jsp" %>
  <title>컴포넌트 모음 | 새봄창업타운</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/common/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_4/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>새봄창업타운 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_4/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 링크</a><a href="#u-head">섹션 머리 · 요금 전환</a><a href="#u-photo">아치 사진 묶음</a><a href="#u-floor">사진 + 설명 카드</a><a href="#u-plan">요금 카드</a><a href="#u-perk">아이콘 혜택</a><a href="#u-event">모임 카드</a><a href="#u-faq">FAQ</a>
        </nav>
      </header>

      <%@ include file="/jsp/common/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 링크</h2><code>css/sian_4/components.css</code></div>
        <div class="uic_row">
          <button class="btn_lf" type="button" data-open-consult>입주 상담 신청</button>
          <button class="btn_lf btn_lf_wm" type="button">따뜻한 버튼</button>
          <button class="btn_lf btn_lf_gh" type="button">선 버튼</button>
          <a class="link_more" href="#" data-soon>자세히 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <code class="uic_code">&lt;button class="btn_lf" data-open-consult&gt;입주 상담 신청&lt;/button&gt;  ← data-open-consult 만 붙이면 어느 페이지에서든 상담 창이 열림</code>
      </section>

      <section class="uic_sec" id="u-head" aria-labelledby="u-head-t">
        <div class="uic_lbl"><h2 id="u-head-t">섹션 머리 · 요금 전환</h2><code>.sec_head · .bill</code></div>
        <div class="sec_head sec_row">
          <div><p class="sec_eye">PLANS</p><h2 class="sec_tit">섹션 제목이 들어갑니다</h2><p class="sec_desc">한 줄 설명. 없으면 빼도 됩니다.</p></div>
          <div class="bill" role="group" aria-label="결제 단위"><button type="button" data-billing="month" aria-pressed="true">월 단위</button><button type="button" data-billing="year" aria-pressed="false">1년 약정 <b>-15%</b></button></div>
        </div>
      </section>

      <section class="uic_sec" id="u-photo" aria-labelledby="u-photo-t">
        <div class="uic_lbl"><h2 id="u-photo-t">아치 사진 묶음</h2><code>.arch · .bubble · .spin · .sticker</code></div>
        <div class="uic_row jc_center">
          <div class="arch_box">
            <figure class="arch"><img src="${pageContext.request.contextPath}/img/facility/coworking.jpg" alt="코워킹 공간" width="900" height="1100"></figure>
            <figure class="bubble"><img src="${pageContext.request.contextPath}/img/facility/seminar-room.jpg" alt="" width="400" height="400"></figure>
            <p class="sticker" aria-hidden="true">시제품 장비 18종</p>
          </div>
        </div>
        <code class="uic_code">&lt;figure class="arch"&gt;&lt;img …&gt;&lt;/figure&gt;  둥근 아치 사진 · &lt;figure class="bubble"&gt; 떠 있는 원형 사진 · &lt;p class="sticker"&gt; 기울어진 꼬리표</code>
      </section>

      <section class="uic_sec" id="u-floor" aria-labelledby="u-floor-t">
        <div class="uic_lbl"><h2 id="u-floor-t">사진 + 설명 카드</h2><code>UI.floorPanel · .fp</code></div>
        <div class="fp" data-ui="floorPanel" data-mock="floors" data-ui-single></div>
        <code class="uic_code">panel.innerHTML = UI.floorPanel(MOCK.flr[0]);</code>
      </section>

      <section class="uic_sec" id="u-plan" aria-labelledby="u-plan-t">
        <div class="uic_lbl"><h2 id="u-plan-t">요금 카드</h2><code>UI.planCard · .plan_grid · .plan</code></div>
        <ul class="plan_grid" data-ui="planCard" data-mock="plans"></ul>
        <code class="uic_code">grid.innerHTML = MOCK.plans.map((p, i) =&gt; UI.planCard(p, i)).join('');  App.reveal(grid);</code>
      </section>

      <section class="uic_sec" id="u-perk" aria-labelledby="u-perk-t">
        <div class="uic_lbl"><h2 id="u-perk-t">아이콘 혜택</h2><code>UI.perkItem · .perk_grid · .perk</code></div>
        <ul class="perk_grid" data-ui="perkItem" data-mock="perks" data-limit="3"></ul>
      </section>

      <section class="uic_sec" id="u-event" aria-labelledby="u-event-t">
        <div class="uic_lbl"><h2 id="u-event-t">모임 카드</h2><code>UI.eventCard · .evs_list · .ev</code></div>
        <ul class="evs_list" data-ui="eventCard" data-mock="events" data-limit="2" data-ui-arg="false"></ul>
        <code class="uic_code">UI.eventCard(모임, 신청여부)  — 남은 자리 3개 이하면 ev_few, 0이면 ev_full</code>
      </section>

      <section class="uic_sec" id="u-faq" aria-labelledby="u-faq-t">
        <div class="uic_lbl"><h2 id="u-faq-t">FAQ</h2><code>UI.faqItem · UI.initAccordion · .qa</code></div>
        <div class="faq_list" data-ui="faqItem" data-mock="faq" data-limit="3" data-ui-after="initAccordion"></div>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_4/include/footer.jsp" %>
</body>
</html>
