<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 7 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_7/include/head.jsp" %>
  <title>컴포넌트 모음 | 한빛AX혁신센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_7/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한빛AX혁신센터 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_7/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 링크</a><a href="#u-head">섹션 머리</a><a href="#u-prog">지원사업 카드</a><a href="#u-notice">공고 목록</a><a href="#u-data">데이터셋 카드</a><a href="#u-story">사진 + 인용 슬라이드</a><a href="#u-cta">상담 띠</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 링크</h2><code>css/sian_7/components.css</code></div>
        <div class="uic_row">
          <a class="btn_pill" href="#" data-soon>무료 진단 신청 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
          <button class="btn btn_pri" type="button">기본 버튼</button>
          <button class="btn btn_line" type="button">선 버튼</button>
          <a class="link_more" href="#" data-soon>전체 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <code class="uic_code">&lt;a class="btn_pill" href="#"&gt;무료 진단 신청 &lt;svg …/&gt;&lt;/a&gt;   &lt;a class="link_more" href="#"&gt;전체 보기 &lt;svg …/&gt;&lt;/a&gt;</code>
      </section>

      <section class="uic_sec" id="u-head" aria-labelledby="u-head-t">
        <div class="uic_lbl"><h2 id="u-head-t">섹션 머리</h2><code>.sec_head</code></div>
        <div class="sec_head sec_row">
          <div><p class="sec_no txt_mono">01 — PROGRAMS</p><h2 class="sec_tit">섹션 제목이 들어갑니다</h2><p class="sec_desc">한 줄 설명. 없으면 빼도 됩니다.</p></div>
          <div class="seg" role="group" aria-label="정렬"><button type="button" aria-pressed="true">마감 임박순</button><button type="button" aria-pressed="false">최신순</button></div>
        </div>
        <div class="chips" role="group" aria-label="분야"><button type="button" aria-pressed="true">전체<small>12</small></button><button type="button" aria-pressed="false">자동차 부품<small>4</small></button><button type="button" aria-pressed="false">철강 · 금속<small>3</small></button></div>
        <code class="uic_code">.sec_head / .sec_row · .seg(정렬 묶음 버튼) · .chips(필터) — aria-pressed 로 선택 표시</code>
      </section>

      <section class="uic_sec" id="u-prog" aria-labelledby="u-prog-t">
        <div class="uic_lbl"><h2 id="u-prog-t">지원사업 카드</h2><code>UI.programCard · .programs · .prog</code></div>
        <ul class="programs" data-ui="programCard" data-mock="programs" data-limit="3"></ul>
        <code class="uic_code">list.innerHTML = MOCK.programs.map(UI.programCard).join('');   // &lt;ul class="programs"&gt;</code>
      </section>

      <section class="uic_sec" id="u-notice" aria-labelledby="u-notice-t">
        <div class="uic_lbl"><h2 id="u-notice-t">공고 목록</h2><code>UI.noticeRow · .nl · .nrow</code></div>
        <div class="uic_pn">
          <table class="nl" role="table">
            <caption class="blind">공고 목록 예시</caption>
            <thead role="rowgroup"><tr role="row"><th scope="col" role="columnheader">상태</th><th scope="col" role="columnheader">공고명</th><th scope="col" role="columnheader">주관</th><th scope="col" role="columnheader">접수기간</th><th scope="col" role="columnheader">남은 기간</th></tr></thead>
            <tbody class="nl_rows" role="rowgroup" data-ui="noticeRow" data-mock="notices" data-limit="4"></tbody>
          </table>
        </div>
        <code class="uic_code">rows.innerHTML = MOCK.notices.map(UI.noticeRow).join('');   // 상태: open · closing · closed</code>
      </section>

      <section class="uic_sec" id="u-data" aria-labelledby="u-data-t">
        <div class="uic_lbl"><h2 id="u-data-t">데이터셋 카드</h2><code>UI.datasetCard · .dg · .dc</code></div>
        <ul class="dg" data-ui="datasetCard" data-mock="datasets" data-limit="4"></ul>
        <code class="uic_code">grid.innerHTML = MOCK.datasets.map(UI.datasetCard).join('');   // 미니 그래프: UI.sparkPath(값[], 너비, 높이, 여백)</code>
      </section>

      <section class="uic_sec" id="u-story" aria-labelledby="u-story-t">
        <div class="uic_lbl"><h2 id="u-story-t">사진 + 인용 슬라이드</h2><code>UI.storyCard · UI.LISTS.stories · Kit.initSliders</code></div>
        <div class="uic_pn uic_pn_dk on_dark">
          <div class="sec_head sec_row"><div><p class="sec_no txt_mono">STORIES</p><h2 class="sec_tit">이야기 슬라이드</h2></div><div class="sl_ctrl" data-target="u-story-rail"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn rnd_dark" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn rnd_dark" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
          <div class="slider" id="u-story-rail" data-list="stories" aria-label="이야기" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div><div class="sl_prog" aria-hidden="true"><span></span></div></div>
        </div>
        <code class="uic_code">&lt;div class="slider" id="아이디" data-list="stories"&gt; + &lt;div class="sl_ctrl" data-target="아이디"&gt;  →  Kit.initSliders(UI.LISTS)</code>
      </section>

      <section class="uic_sec" id="u-cta" aria-labelledby="u-cta-t">
        <div class="uic_lbl"><h2 id="u-cta-t">상담 띠</h2><code>.cs</code></div>
        <section class="cs"><div class="cs_in inner"><div><h2 class="cs_tit">어디서부터 시작할지 모르겠다면</h2><p class="cs_desc">AX 전문위원이 48시간 안에 맞는 사업을 정리해 드립니다.</p></div><a class="btn_pill" href="#" data-soon>무료 진단 신청 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></div></section>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_7/include/footer.jsp" %>
</body>
</html>
