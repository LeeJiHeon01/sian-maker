<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_10/include/head.jsp" %>
  <title>한빛시 청년창업지원센터 | 창업 단계별 지원 · 공고 · 교육 · 공간 예약</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_10/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_10/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_10/include/header.jsp" %>

  <main id="main">
    <%-- 1. 비주얼: 어두운 사진 전체 폭 + 왼쪽 큰 글자 + 통합검색, 아래 지금 접수 중 카드 --%>
    <section class="hero" aria-labelledby="hero-tit">
      <div class="hero_bg" aria-hidden="true"><img src="${pageContext.request.contextPath}/img/news/meeting.jpg" alt="" width="1920" height="1080"></div>
      <div class="inner hero_in">
        <p class="hero_eye" data-reveal>한빛시 청년창업지원센터</p>
        <h1 class="hero_tit" id="hero-tit" data-reveal>만 39세 이하 창업자의<br>첫 3년을 돕는 한빛시 거점</h1>
        <p class="hero_desc" data-reveal data-reveal-delay="1">사업화 자금 · 입주 공간 · 창업 교육 · 회의실 대관</p>
        <form class="hero_srch" role="search" data-srch data-reveal data-reveal-delay="2">
          <label class="blind" for="hero-q">공고 · 교육 · 공간 통합검색</label>
          <input class="hero_q" id="hero-q" type="search" placeholder="예) 시제품 제작비, 영상 스튜디오, IR 피칭" autocomplete="off">
          <button class="btn btn_pri" type="submit">검색</button>
        </form>
      </div>
      <div class="inner hero_now">
        <p class="now_lbl"><span class="now_dot" aria-hidden="true"></span>지금 접수 중인 공고</p>
        <ul class="now_list" data-now aria-busy="true"></ul>
      </div>
    </section>

    <%-- 2. 창업 단계별 지원 찾기 (계단 탭) --%>
    <section class="sec" id="stage" aria-labelledby="stg-tit">
      <div class="inner">
        <div class="sec_head is_center" data-reveal>
          <p class="sec_eye">맞춤 지원 찾기</p>
          <h2 class="sec_tit" id="stg-tit">창업 단계별 <em>지원 찾기</em></h2>
          <p class="sec_desc">지금 단계를 고르면 받을 수 있는 지원사업 · 교육 · 공간이 한 번에 나옵니다.</p>
        </div>
        <div class="stg" data-stage data-reveal data-reveal-delay="1">
          <div class="stg_tabs" role="tablist" aria-label="창업 단계"></div>
          <div class="stg_pn" id="stg-panel" role="tabpanel" tabindex="0"></div>
        </div>
      </div>
    </section>

    <%-- 3. 지원사업 공고 (상태 원 타임라인) --%>
    <section class="sec sec_soft" id="biz" aria-labelledby="biz-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">지원사업</p>
            <h2 class="sec_tit" id="biz-tit">사업 공고</h2>
            <p class="sec_desc">마감이 가까운 공고부터 보여 줍니다. 신청서는 3단계로 작성합니다.</p>
          </div>
          <a class="link_more" href="#" data-soon>공고 전체 보기 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <ol class="tl" data-tl aria-busy="true" data-reveal data-reveal-delay="1"></ol>
      </div>
    </section>

    <%-- 4. 교육과정 (짙은 청록: 왼쪽 머리 + 오른쪽 사진 카드 슬라이드) --%>
    <section class="sec on_dark" id="edu" aria-labelledby="edu-tit">
      <div class="inner edu">
        <div class="edu_head" data-reveal>
          <p class="sec_eye">교육 · 행사</p>
          <h2 class="sec_tit" id="edu-tit">12월 모집<br><em>창업 교육과정</em></h2>
          <p class="sec_desc">수강료는 모두 무료이고, 80% 이상 출석하면 수료증이 나옵니다.</p>
          <div class="sl_ctrl" data-target="edu-rail">
            <button class="arw_btn" type="button" data-prev aria-label="이전 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M14 9H4M8 4.5L3.5 9 8 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p>
            <button class="arw_btn" type="button" data-next aria-label="다음 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
          <a class="btn btn_inv" href="#" data-soon>교육 일정 달력 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="edu_main" data-reveal data-reveal-delay="1">
          <div class="slider" id="edu-rail" data-list="courses" aria-label="교육과정 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 공간예약 (펼쳐지는 사진 칸) --%>
    <section class="sec" id="space" aria-labelledby="spc-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">공간예약</p>
            <h2 class="sec_tit" id="spc-tit">회의실 · 스튜디오 예약</h2>
            <p class="sec_desc">공간을 누르면 정원 · 운영 시간 · 오늘 빈 시간이 나옵니다. 회원은 하루 4시간까지 무료입니다.</p>
          </div>
        </div>
        <div class="spc" data-space data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 6. 센터 소식 (공지 │ 자료실 카드 2×2) + 자주 묻는 질문 --%>
    <section class="sec sec_soft" id="news" aria-labelledby="news-tit">
      <div class="inner news">
        <div class="news_main" data-reveal>
          <div class="news_head">
            <h2 class="sec_tit" id="news-tit">센터 소식</h2>
            <div class="tabs" role="tablist" aria-label="소식 종류" data-news-tabs>
              <button class="tab" type="button" role="tab" id="tab-ntc" aria-controls="pn-ntc" aria-selected="true">공지사항</button>
              <button class="tab" type="button" role="tab" id="tab-file" aria-controls="pn-file" aria-selected="false" tabindex="-1">자료실</button>
            </div>
          </div>
          <div id="pn-ntc" role="tabpanel" aria-labelledby="tab-ntc"><ul class="nws_list" data-notices aria-busy="true"></ul></div>
          <div id="pn-file" role="tabpanel" aria-labelledby="tab-file" hidden><ul class="nws_list" data-files aria-busy="true"></ul></div>
        </div>
        <section class="faq" id="faq" aria-labelledby="faq-tit" data-reveal data-reveal-delay="1">
          <div class="faq_head">
            <h2 class="faq_tit" id="faq-tit">자주 묻는 질문</h2>
            <a class="link_more" href="#" data-soon>전체 FAQ <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          </div>
          <ul class="faq_list" data-faq></ul>
        </section>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_10/include/footer.jsp" %>
</body>
</html>
