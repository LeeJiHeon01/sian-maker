<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 6 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>컴포넌트 모음 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한결 AI 교육센터 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_6/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼</a><a href="#u-hero">메인 비주얼 슬라이드</a><a href="#u-course">과정 카드 슬라이드</a><a href="#u-notice">공지 한 줄</a><a href="#u-faq">FAQ</a><a href="#u-review">후기 카드</a><a href="#u-cal">달력</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼</h2><code>css/sian_6/components.css</code></div>
        <div class="uic_row">
          <button class="btn btn_pri" type="button">과정 둘러보기</button>
          <button class="btn btn_line" type="button">선 버튼</button>
          <button class="apb" type="button">신청하기</button>
          <button class="apb apb_wait" type="button">대기 신청</button>
          <button class="rnd_btn" type="button" aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        </div>
      </section>

      <section class="uic_sec" id="u-hero" aria-labelledby="u-hero-t">
        <div class="uic_lbl"><h2 id="u-hero-t">메인 비주얼 슬라이드</h2><code>UI.initHeroSlider · .hero</code></div>
        <section class="hero" data-ui-init="initHeroSlider" aria-roledescription="carousel" aria-label="주요 안내">
          <div class="inner">
            <div class="swiper hero_sw">
              <div class="swiper-wrapper">
                <div class="swiper-slide hero_sl">
                  <div class="hero_text">
                    <p class="hero_kick"><span class="st st_ok">12월 과정 접수 중</span></p>
                    <h2 class="hero_tit">AI, 오늘 처음이어도<br>괜찮아요</h2>
                    <p class="hero_desc">챗봇에게 질문하는 법부터 일상 문서 쓰기까지. 한결시민이라면 수강료 없이 6주 만에 손에 익힙니다.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#courses">모집 중인 과정 보기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_line" href="#apply">바로 신청</a>
                    </div>
                  </div>
                  <figure class="hero_fig">
                    <img src="${pageContext.request.contextPath}/img/news/workshop.jpg" alt="실습실에서 수강생들이 노트북을 펴 놓고 함께 화면을 보고 있다." width="1200" height="900" fetchpriority="high">
                    <figcaption class="hero_chip"><b class="txt_num">12.02 개강</b><span>생성형 AI 첫걸음 · 정원 24명</span></figcaption>
                  </figure>
                </div>
                <div class="swiper-slide hero_sl">
                  <div class="hero_text">
                    <p class="hero_kick"><span class="st st_few">마감 임박 · 1자리</span></p>
                    <h2 class="hero_tit">퇴근 후 토요일 3시간,<br>파이썬으로 일 줄이기</h2>
                    <p class="hero_desc">엑셀 합치기, 메일 일괄 발송처럼 매달 반복하는 일을 직접 자동화해 봅니다. 회사 노트북으로 그대로 따라 할 수 있어요.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#apply" data-pick="2">이 과정 신청하기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_line" href="#" data-soon>커리큘럼</a>
                    </div>
                  </div>
                  <figure class="hero_fig">
                    <img src="${pageContext.request.contextPath}/img/equipment/laptop.jpg" alt="책상 위에 코드 편집 화면이 열린 노트북이 놓여 있다." width="1200" height="900" loading="lazy">
                    <figcaption class="hero_chip"><b class="txt_num">12.06 개강</b><span>파이썬 업무 자동화 · 8회</span></figcaption>
                  </figure>
                </div>
                <div class="swiper-slide hero_sl">
                  <div class="hero_text">
                    <p class="hero_kick"><span class="st st_ok">60세 이상 · 4회 과정</span></p>
                    <h2 class="hero_tit">휴대폰에 말로 묻고<br>병원 예약까지</h2>
                    <p class="hero_desc">어르신 스마트폰 AI 비서 교실. 큰 글씨 교재와 보조 강사가 함께해서 천천히, 끝까지 따라올 수 있습니다.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#apply" data-pick="3">이 과정 신청하기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_line" href="tel:031-555-0240">전화로 신청 031-555-0240</a>
                    </div>
                  </div>
                  <figure class="hero_fig">
                    <img src="${pageContext.request.contextPath}/img/facility/seminar-room.jpg" alt="창가에 긴 책상이 놓인 밝은 세미나실." width="1200" height="900" loading="lazy">
                    <figcaption class="hero_chip"><b class="txt_num">12.03 개강</b><span>매주 수요일 오후 2시</span></figcaption>
                  </figure>
                </div>
              </div>
            </div>
            <div class="hero_ctrl">
              <p class="hero_cnt txt_num" aria-hidden="true"><b data-current>01</b> / <span data-total>03</span></p>
              <div class="hero_bar" aria-hidden="true"><span></span></div>
              <button class="rnd_btn" type="button" data-hero="prev" aria-label="이전 안내"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="rnd_btn" type="button" data-hero="toggle" aria-label="자동 넘김 정지">
                <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
                <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
              </button>
              <button class="rnd_btn" type="button" data-hero="next" aria-label="다음 안내"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </section>
        <code class="uic_code">UI.initHeroSlider(document.querySelector('.hero'));</code>
      </section>

      <section class="uic_sec" id="u-course" aria-labelledby="u-course-t">
        <div class="uic_lbl"><h2 id="u-course-t">과정 카드 슬라이드</h2><code>UI.courseCard · UI.fillSlider</code></div>
        <div class="uic_row jc_end mb_16"><div class="sl_ctrl" data-target="u-course"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-course" data-ui-slider="courseCard" data-mock="courses" data-view='{"0":1,"601":2,"1025":3}' aria-label="과정 목록"></div>
        <code class="uic_code">UI.fillSlider(slider, {{ items: MOCK.crss, render: UI.courseCard, view: {{0:1, 601:2, 1025:3}}, empty: '…' }});</code>
      </section>

      <section class="uic_sec" id="u-notice" aria-labelledby="u-notice-t">
        <div class="uic_lbl"><h2 id="u-notice-t">공지 한 줄</h2><code>UI.noticeRow · .ntc_list</code></div>
        <ul class="ntc_list" data-ui="noticeRow" data-mock="notices" data-limit="4"></ul>
      </section>

      <section class="uic_sec" id="u-faq" aria-labelledby="u-faq-t">
        <div class="uic_lbl"><h2 id="u-faq-t">FAQ</h2><code>UI.faqItem · UI.initAccordion · .acc</code></div>
        <div class="acc" data-ui="faqItem" data-mock="faqs" data-limit="3" data-ui-after="initAccordion"></div>
      </section>

      <section class="uic_sec" id="u-review" aria-labelledby="u-review-t">
        <div class="uic_lbl"><h2 id="u-review-t">후기 카드</h2><code>UI.reviewCard · .rv</code></div>
        <div class="uic_row jc_end mb_16"><div class="sl_ctrl" data-target="u-review"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-review" data-ui-slider="reviewCard" data-mock="reviews" data-view='{"0":1,"601":2}' aria-label="후기"></div>
      </section>

      <section class="uic_sec" id="u-cal" aria-labelledby="u-cal-t">
        <div class="uic_lbl"><h2 id="u-cal-t">달력</h2><code>UI.initCalendar · .cal</code></div>
        <div class="uic_pn uic_pn_sf">
          <div class="cal" data-ui-init="initCalendar" aria-label="일정 달력">
            <div class="cal_head">
              <h2 class="cal_tit">교육 일정</h2>
              <div class="cal_nav">
                <button class="rnd_btn" type="button" data-cal="prev" aria-label="이전 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <p class="cal_mon txt_num" aria-live="polite" data-cal-month>2026년 11월</p>
                <button class="rnd_btn" type="button" data-cal="next" aria-label="다음 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <button class="btn btn_sm btn_line" type="button" data-cal="today">오늘</button>
              </div>
            </div>
            <table class="cal_tbl">
              <caption class="blind" data-cal-caption>2026년 11월 교육 일정</caption>
              <thead>
                <tr><th scope="col" class="is_sun">일</th><th scope="col">월</th><th scope="col">화</th><th scope="col">수</th><th scope="col">목</th><th scope="col">금</th><th scope="col" class="is_sat">토</th></tr>
              </thead>
              <tbody data-cal-body></tbody>
            </table>
            <ul class="cal_lgd" aria-label="일정 구분">
              <li><span class="dot dot_edu"></span>교육</li>
              <li><span class="dot dot_event"></span>행사</li>
              <li><span class="dot dot_ntc"></span>접수 · 안내</li>
            </ul>
            <div class="cal_list">
              <h3 class="cal_ltit">이달의 주요 일정</h3>
              <ul data-cal-list></ul>
            </div>
          </div>
        </div>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
