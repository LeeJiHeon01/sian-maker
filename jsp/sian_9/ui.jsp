<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 9 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_9/include/head.jsp" %>
  <title>컴포넌트 모음 | 프로토랩</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_9/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>프로토랩 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_9/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 링크</a><a href="#u-form">입력</a><a href="#u-proc">공정 비교 카드</a><a href="#u-case">사례 카드</a><a href="#u-flow">진행 단계</a><a href="#u-store">장비 카드</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 링크</h2><code>css/sian_9/components.css</code></div>
        <div class="uic_row">
          <button class="btn_sq btn_sq_or" type="button">견적 요청</button>
          <button class="btn_sq" type="button">기본</button>
          <button class="btn_sq btn_sq_ln" type="button">선 버튼</button>
          <a class="link_more" href="#" data-soon>전체 사례 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
      </section>

      <section class="uic_sec" id="u-form" aria-labelledby="u-form-t">
        <div class="uic_lbl"><h2 id="u-form-t">입력</h2><code>.rng · .step · .sw · .tags</code></div>
        <div class="uic_pn uic_pn_sf">
          <div class="uic_row gap_24">
            <label class="sw"><input type="checkbox"><span class="sw_ui" aria-hidden="true"></span>급행 (출고 하루 단축)</label>
            <div class="tags" role="group" aria-label="분류"><button type="button" aria-pressed="true">전체</button><button type="button" aria-pressed="false">전자기기</button><button type="button" aria-pressed="false">기구 부품</button></div>
          </div>
        </div>
        <code class="uic_code">스위치: &lt;label class="sw"&gt;&lt;input type="checkbox"&gt;&lt;span class="sw_ui"&gt;&lt;/span&gt;문구&lt;/label&gt;   필터: &lt;div class="tags"&gt;&lt;button aria-pressed="true"&gt;…&lt;/button&gt;&lt;/div&gt;</code>
      </section>

      <section class="uic_sec" id="u-proc" aria-labelledby="u-proc-t">
        <div class="uic_lbl"><h2 id="u-proc-t">공정 비교 카드</h2><code>UI.procCard · UI.fillBars · .procs · .proc</code></div>
        <ul class="procs is_vis" data-ui="procCard" data-mock="processes"></ul>
        <code class="uic_code">list.innerHTML = MOCK.processes.map(UI.procCard).join('');  UI.fillBars(list);  // 막대는 .is_vis 일 때 차오름</code>
      </section>

      <section class="uic_sec" id="u-case" aria-labelledby="u-case-t">
        <div class="uic_lbl"><h2 id="u-case-t">사례 카드</h2><code>UI.caseCard · .case_grid · .case</code></div>
        <ul class="case_grid" data-ui="caseCard" data-mock="cases" data-limit="3"></ul>
      </section>

      <section class="uic_sec" id="u-flow" aria-labelledby="u-flow-t">
        <div class="uic_lbl"><h2 id="u-flow-t">진행 단계</h2><code>UI.flowStep · .flow_trk · .fstp</code></div>
        <div class="flow_trk"><span class="flow_line" aria-hidden="true"><span></span></span><ol class="flow_list" data-ui="flowStep" data-mock="flow"></ol></div>
      </section>

      <section class="uic_sec" id="u-store" aria-labelledby="u-store-t">
        <div class="uic_lbl"><h2 id="u-store-t">장비 카드</h2><code>UI.storeItem · .shop_grid · .item</code></div>
        <ul class="shop_grid" data-ui="storeItem" data-mock="store"></ul>
        <code class="uic_code">그림: UI.ART[키]() — printer-dark · printer-light · printer-resin · printer-mini</code>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_9/include/footer.jsp" %>
</body>
</html>
