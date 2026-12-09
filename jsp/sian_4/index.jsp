<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_4/include/head.jsp" %>
  <title>새봄창업타운 | 아이디어를 제품으로 만드는 동네</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_4/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_4/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_4/include/header.jsp" %>

  <main id="main">
    <%-- 1. 히어로: 아치형 사진 + 동그란 사진 + 회전 배지 --%>
    <section class="hero" aria-labelledby="hero-title">
      <div class="inner hero_grid">
        <div class="hero_copy">
          <p class="hero_pill" data-reveal><span class="hero_live" aria-hidden="true"></span>2027년 10월 오픈 · 지금 입주 상담 중</p>
          <h1 class="hero_tit" id="hero-title" data-reveal data-reveal-delay="1">아이디어를 제품으로<br>만드는 사람들의 <span>동네</span></h1>
          <p class="hero_desc" data-reveal data-reveal-delay="2">책상 하나부터 팀 사무실, 시제품 장비실까지. 제조 창업에 필요한 걸 한 건물에 모았어요.</p>
          <div class="hero_cta" data-reveal data-reveal-delay="3">
            <button class="btn_lf btn_lf_wm" type="button" data-open-consult>입주 상담 신청 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <a class="btn_lf btn_lf_gh" href="#floors">공간 둘러보기</a>
          </div>
          <dl class="hero_fact" data-reveal data-reveal-delay="4">
            <div><dt>규모</dt><dd>지상 5층</dd></div>
            <div><dt>입주 정원</dt><dd>40개사</dd></div>
            <div><dt>메이커 랩</dt><dd>장비 18종</dd></div>
            <div><dt>출입</dt><dd>24시간</dd></div>
          </dl>
        </div>
        <div class="hero_vis" data-reveal data-reveal-delay="1">
          <figure class="arch"><img src="${pageContext.request.contextPath}/img/facility/coworking.jpg" alt="창이 큰 3층 코워킹 공간" width="900" height="1100" fetchpriority="high"></figure>
          <figure class="bubble"><img src="${pageContext.request.contextPath}/img/facility/seminar-room.jpg" alt="" width="400" height="400"></figure>
          <div class="spin" aria-hidden="true">
            <svg viewBox="0 0 120 120"><defs><path id="spin-path" d="M60 60m-44 0a44 44 0 1 1 88 0a44 44 0 1 1 -88 0"/></defs>
              <text><textPath href="#spin-path">OPEN 24 HOURS · SAEBOM TOWN · </textPath></text></svg>
            <span>24h</span>
          </div>
          <p class="sticker" aria-hidden="true"><svg viewBox="0 0 20 20"><path d="M13.5 2.5a4 4 0 00-4.9 5.1L3 13.2 6.8 17l5.6-5.6a4 4 0 005.1-4.9l-2.6 2.6-2.6-.6-.6-2.6z" fill="currentColor"/></svg>시제품 장비 18종</p>
        </div>
      </div>
    </section>

    <%-- 2. 층별 안내 (건물 그림의 층을 누르거나 탭을 눌러 전환) --%>
    <section class="sec flr" id="floors" aria-labelledby="floors-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <p class="sec_eye">층별 안내</p>
          <h2 class="sec_tit" id="floors-title">층마다 하는 일이 달라요</h2>
        </div>
        <div class="flr_body">
          <div class="flr_bldg" data-reveal>
            <svg class="bld" viewBox="0 0 520 560" role="img" aria-label="새봄창업타운 5층 건물. 층을 누르면 층별 안내가 바뀝니다.">
              <ellipse cx="260" cy="510" rx="230" ry="40" fill="#e9dcc6"/>
              <g class="bld_floor" data-floor="1" tabindex="-1">
                <polygon class="bld_left" points="90,385 260,470 260,516 90,431"/>
                <polygon class="bld_right" points="260,470 430,385 430,431 260,516"/>
                <g class="bld_win"><path d="M104 404l16 8v18l-16-8z"/><path d="M274 467l16 -8v18l-16 8z"/><path d="M130 417l16 8v18l-16-8z"/><path d="M300 454l16 -8v18l-16 8z"/><path d="M156 430l16 8v18l-16-8z"/><path d="M326 441l16 -8v18l-16 8z"/><path d="M182 443l16 8v18l-16-8z"/><path d="M352 428l16 -8v18l-16 8z"/><path d="M208 456l16 8v18l-16-8z"/><path d="M378 415l16 -8v18l-16 8z"/><path d="M234 469l16 8v18l-16-8z"/><path d="M404 402l16 -8v18l-16 8z"/></g>
                <polygon class="bld_top" points="260,300 430,385 260,470 90,385"/>
                <text class="bld_lbl" x="260" y="391" text-anchor="middle">1F</text>
              </g>
              <g class="bld_floor" data-floor="2" tabindex="-1">
                <polygon class="bld_left" points="90,329 260,414 260,460 90,375"/>
                <polygon class="bld_right" points="260,414 430,329 430,375 260,460"/>
                <g class="bld_win"><path d="M104 348l16 8v18l-16-8z"/><path d="M274 411l16 -8v18l-16 8z"/><path d="M130 361l16 8v18l-16-8z"/><path d="M300 398l16 -8v18l-16 8z"/><path d="M156 374l16 8v18l-16-8z"/><path d="M326 385l16 -8v18l-16 8z"/><path d="M182 387l16 8v18l-16-8z"/><path d="M352 372l16 -8v18l-16 8z"/><path d="M208 400l16 8v18l-16-8z"/><path d="M378 359l16 -8v18l-16 8z"/><path d="M234 413l16 8v18l-16-8z"/><path d="M404 346l16 -8v18l-16 8z"/></g>
                <polygon class="bld_top" points="260,244 430,329 260,414 90,329"/>
                <text class="bld_lbl" x="260" y="335" text-anchor="middle">2F</text>
              </g>
              <g class="bld_floor" data-floor="3" tabindex="-1">
                <polygon class="bld_left" points="90,273 260,358 260,404 90,319"/>
                <polygon class="bld_right" points="260,358 430,273 430,319 260,404"/>
                <g class="bld_win"><path d="M104 292l16 8v18l-16-8z"/><path d="M274 355l16 -8v18l-16 8z"/><path d="M130 305l16 8v18l-16-8z"/><path d="M300 342l16 -8v18l-16 8z"/><path d="M156 318l16 8v18l-16-8z"/><path d="M326 329l16 -8v18l-16 8z"/><path d="M182 331l16 8v18l-16-8z"/><path d="M352 316l16 -8v18l-16 8z"/><path d="M208 344l16 8v18l-16-8z"/><path d="M378 303l16 -8v18l-16 8z"/><path d="M234 357l16 8v18l-16-8z"/><path d="M404 290l16 -8v18l-16 8z"/></g>
                <polygon class="bld_top" points="260,188 430,273 260,358 90,273"/>
                <text class="bld_lbl" x="260" y="279" text-anchor="middle">3F</text>
              </g>
              <g class="bld_floor" data-floor="4" tabindex="-1">
                <polygon class="bld_left" points="90,217 260,302 260,348 90,263"/>
                <polygon class="bld_right" points="260,302 430,217 430,263 260,348"/>
                <g class="bld_win"><path d="M104 236l16 8v18l-16-8z"/><path d="M274 299l16 -8v18l-16 8z"/><path d="M130 249l16 8v18l-16-8z"/><path d="M300 286l16 -8v18l-16 8z"/><path d="M156 262l16 8v18l-16-8z"/><path d="M326 273l16 -8v18l-16 8z"/><path d="M182 275l16 8v18l-16-8z"/><path d="M352 260l16 -8v18l-16 8z"/><path d="M208 288l16 8v18l-16-8z"/><path d="M378 247l16 -8v18l-16 8z"/><path d="M234 301l16 8v18l-16-8z"/><path d="M404 234l16 -8v18l-16 8z"/></g>
                <polygon class="bld_top" points="260,132 430,217 260,302 90,217"/>
                <text class="bld_lbl" x="260" y="223" text-anchor="middle">4F</text>
              </g>
              <g class="bld_floor" data-floor="5" tabindex="-1">
                <polygon class="bld_left" points="90,161 260,246 260,292 90,207"/>
                <polygon class="bld_right" points="260,246 430,161 430,207 260,292"/>
                <g class="bld_win"><path d="M104 180l16 8v18l-16-8z"/><path d="M274 243l16 -8v18l-16 8z"/><path d="M130 193l16 8v18l-16-8z"/><path d="M300 230l16 -8v18l-16 8z"/><path d="M156 206l16 8v18l-16-8z"/><path d="M326 217l16 -8v18l-16 8z"/><path d="M182 219l16 8v18l-16-8z"/><path d="M352 204l16 -8v18l-16 8z"/><path d="M208 232l16 8v18l-16-8z"/><path d="M378 191l16 -8v18l-16 8z"/><path d="M234 245l16 8v18l-16-8z"/><path d="M404 178l16 -8v18l-16 8z"/></g>
                <polygon class="bld_top" points="260,76 430,161 260,246 90,161"/>
                <text class="bld_lbl" x="260" y="167" text-anchor="middle">5F</text>
              </g>
              <g class="bld_deco"><circle cx="200" cy="146" r="18" fill="#2c7560"/><rect x="198" y="160" width="4" height="10" fill="#6b4a2a"/><circle cx="330" cy="156" r="14" fill="#2c7560"/><path d="M250 116l40 20-40 20-40-20z" fill="#9cc7e0" opacity=".8"/></g>
            </svg>
          </div>
          <div class="flr_info" data-reveal data-reveal-delay="1">
            <ul class="ftabs" role="tablist" aria-label="층 선택">
              <li role="presentation"><button class="ftab" type="button" role="tab" id="ftab-5" aria-controls="floor-panel" aria-selected="false" tabindex="-1" data-floor-tab="5"><b>5F</b><span data-floor-name="5"></span></button></li>
              <li role="presentation"><button class="ftab" type="button" role="tab" id="ftab-4" aria-controls="floor-panel" aria-selected="false" tabindex="-1" data-floor-tab="4"><b>4F</b><span data-floor-name="4"></span></button></li>
              <li role="presentation"><button class="ftab" type="button" role="tab" id="ftab-3" aria-controls="floor-panel" aria-selected="true" data-floor-tab="3"><b>3F</b><span data-floor-name="3"></span></button></li>
              <li role="presentation"><button class="ftab" type="button" role="tab" id="ftab-2" aria-controls="floor-panel" aria-selected="false" tabindex="-1" data-floor-tab="2"><b>2F</b><span data-floor-name="2"></span></button></li>
              <li role="presentation"><button class="ftab" type="button" role="tab" id="ftab-1" aria-controls="floor-panel" aria-selected="false" tabindex="-1" data-floor-tab="1"><b>1F</b><span data-floor-name="1"></span></button></li>
            </ul>
            <div class="fp" id="floor-panel" role="tabpanel" aria-labelledby="ftab-3" aria-live="polite" data-floor-panel></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 3. 입주 요금 (월 / 1년 약정 전환) --%>
    <section class="sec plans" id="plans" aria-labelledby="plans-title">
      <div class="inner">
        <div class="sec_head sec_ctr" data-reveal>
          <p class="sec_eye">입주 요금</p>
          <h2 class="sec_tit" id="plans-title">팀 크기에 맞게 고르세요</h2>
          <div class="bill" role="group" aria-label="결제 방식">
            <button type="button" data-billing="month" aria-pressed="true">월 결제</button>
            <button type="button" data-billing="year" aria-pressed="false">1년 약정 <em>-15%</em></button>
          </div>
        </div>
        <ul class="plan_grid" data-plans></ul>
        <p class="plan_note" data-reveal>부가세 별도 · 관리비 · 인터넷 · 전기료 포함 · 사전 등록 기업은 첫 달 무료</p>
      </div>
    </section>

    <%-- 4. 입주 혜택 --%>
    <section class="sec perks" id="perks" aria-labelledby="perks-title">
      <div class="inner perk_in">
        <div class="sec_head" data-reveal>
          <p class="sec_eye">입주 혜택</p>
          <h2 class="sec_tit" id="perks-title">책상 말고도<br>이런 걸 드려요</h2>
          <p class="sec_desc">입주사는 별도 신청 없이 모든 혜택을 쓸 수 있어요.</p>
        </div>
        <ul class="perk_grid" data-perks></ul>
      </div>
    </section>

    <%-- 5. 이번 달 모임 --%>
    <section class="sec evs" id="events" aria-labelledby="events-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_eye">커뮤니티</p>
            <h2 class="sec_tit" id="events-title">이번 달 모임</h2>
          </div>
          <a class="link_more" href="#" data-soon>전체 일정 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <ul class="evs_list" data-events aria-busy="true"></ul>
      </div>
    </section>

    <%-- 6. 자주 묻는 질문 --%>
    <section class="sec faq" id="faq" aria-labelledby="faq-title">
      <div class="inner faq_in">
        <div class="sec_head" data-reveal>
          <p class="sec_eye">FAQ</p>
          <h2 class="sec_tit" id="faq-title">자주 묻는 질문</h2>
          <p class="sec_desc">더 궁금한 점은 입주 상담에서 편하게 물어보세요.</p>
          <button class="btn_lf mt_24" type="button" data-open-consult>입주 상담 신청</button>
        </div>
        <div class="faq_list" data-faq data-reveal data-reveal-delay="1"></div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_4/include/footer.jsp" %>

</body>
</html>
