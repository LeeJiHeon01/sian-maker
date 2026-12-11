<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>한빛시 청년창업지원센터 | 지원사업 공고 · 창업 교육 · 공간 예약</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main">
    <%-- 1. 비주얼: 왼쪽 소개 글 + 오른쪽 마감 · 행사 달력 (달력이 주인공) --%>
    <section class="hero" aria-labelledby="hero-tit">
      <div class="inner hero_in">
        <div class="hero_txt" data-reveal>
          <p class="hero_eye">한빛시 청년창업지원센터</p>
          <h1 class="hero_tit" id="hero-tit">만 39세 이하 예비 · 초기 창업자의<br><em>사업화 · 공간 · 교육</em> 지원 창구</h1>
          <p class="hero_desc">사업화 자금 · 입주 공간 · 창업 교육 · 전문가 상담</p>
          <div class="hero_act">
            <a class="btn btn_pri" href="#biz">접수 중인 공고 보기 <span class="btn_ar" aria-hidden="true">→</span></a>
            <a class="btn btn_line" href="#rsv">회의실 · 스튜디오 예약</a>
          </div>
          <p class="hero_note" data-hero-note></p>
        </div>
        <div class="cal" data-cal data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 2. 바로가기 --%>
    <nav class="qk" aria-label="자주 찾는 메뉴">
      <div class="inner">
        <ul class="qk_list" data-quick></ul>
      </div>
    </nav>

    <%-- 3. 지원사업 공고 (상태 칩 + 표) --%>
    <section class="sec" id="biz" aria-labelledby="biz-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">지원사업</p>
            <h2 class="sec_tit" id="biz-tit">사업 공고</h2>
            <p class="sec_desc">접수 중인 공고를 마감이 가까운 순서로 확인하고 온라인으로 신청합니다.</p>
          </div>
          <div class="chips" role="group" aria-label="공고 상태로 거르기" data-biz-chips></div>
        </div>
        <div class="biz_wrap" data-reveal data-reveal-delay="1">
          <table class="biz_tbl" role="table">
            <caption class="blind">지원사업 공고 목록 — 상태, 분야, 사업명과 지원 내용, 접수 기간, 마감까지 남은 날</caption>
            <colgroup><col class="w_10"><col class="w_10"><col><col class="w_20"><col class="w_10"></colgroup>
            <thead role="rowgroup">
              <tr role="row"><th scope="col" role="columnheader">상태</th><th scope="col" role="columnheader">분야</th><th scope="col" role="columnheader">사업명</th><th scope="col" role="columnheader">접수 기간</th><th scope="col" role="columnheader">마감</th></tr>
            </thead>
            <tbody role="rowgroup" data-biz aria-busy="true"></tbody>
          </table>
        </div>
        <div class="sec_foot">
          <p class="sec_note">신청서는 3단계(신청자 정보 → 사업 계획 → 확인 · 제출)로 작성하며, 중간 저장 후 이어 쓸 수 있습니다.</p>
          <a class="link_more" href="#" data-soon>공고 전체 보기 <span aria-hidden="true">→</span></a>
        </div>
      </div>
    </section>

    <%-- 4. 교육과정 (남색 띠: 왼쪽 분야 + 오른쪽 카드 슬라이드) --%>
    <section class="sec on_dark" id="edu" aria-labelledby="edu-tit">
      <div class="inner edu">
        <div class="edu_side" data-reveal>
          <p class="sec_eye">교육 · 행사</p>
          <h2 class="sec_tit" id="edu-tit">12월 <em>창업 교육과정</em></h2>
          <p class="sec_desc">분야를 고르면 모집 중인 과정만 보입니다. 수강료는 모두 무료입니다.</p>
          <ul class="edu_cats" aria-label="교육 분야" data-edu-cats></ul>
          <div class="sl_ctrl" data-target="edu-rail">
            <button class="arw_btn" type="button" data-prev aria-label="이전 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p>
            <button class="arw_btn" type="button" data-next aria-label="다음 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </div>
        <div class="edu_main" data-reveal data-reveal-delay="1">
          <div class="slider" id="edu-rail" data-list="courses" aria-label="교육과정 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 공간 예약 현황 (날짜 탭 + 공간 × 시간 표) --%>
    <section class="sec sec_soft" id="rsv" aria-labelledby="rsv-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">공간예약</p>
            <h2 class="sec_tit" id="rsv-tit">회의실 · 스튜디오 예약 현황</h2>
            <p class="sec_desc">날짜를 고르면 공간별 빈 시간이 보입니다. 회원은 하루 4시간까지 무료입니다.</p>
          </div>
          <div class="rsv_days" role="tablist" aria-label="예약 날짜" data-rsv-days></div>
        </div>
        <div class="rsv" id="rsv-panel" role="tabpanel" data-rsv data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 6. 센터 소식 (공지 │ 자료실 탭) + 행사 일정 --%>
    <section class="sec" id="news" aria-labelledby="news-tit">
      <div class="inner news">
        <div class="news_main" data-reveal>
          <div class="news_head">
            <h2 class="sec_tit" id="news-tit">센터 소식</h2>
            <div class="tabs" role="tablist" aria-label="소식 종류" data-news-tabs>
              <button class="tab" type="button" role="tab" id="tab-ntc" aria-controls="pn-ntc" aria-selected="true">공지사항</button>
              <button class="tab" type="button" role="tab" id="tab-file" aria-controls="pn-file" aria-selected="false" tabindex="-1">자료실</button>
            </div>
            <a class="link_more" href="#" data-soon>더보기 <span aria-hidden="true">→</span></a>
          </div>
          <div id="pn-ntc" role="tabpanel" aria-labelledby="tab-ntc"><ul class="ntc_list" data-notices aria-busy="true"></ul></div>
          <div id="pn-file" role="tabpanel" aria-labelledby="tab-file" hidden><ul class="ntc_list" data-files aria-busy="true"></ul></div>
        </div>
        <section class="evt" aria-labelledby="evt-tit" data-reveal data-reveal-delay="1">
          <div class="evt_head">
            <h2 class="evt_tit" id="evt-tit">12월 행사 일정</h2>
            <a class="link_more" href="#" data-soon>달력 보기 <span aria-hidden="true">→</span></a>
          </div>
          <ul class="evt_list" data-events aria-busy="true"></ul>
        </section>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
