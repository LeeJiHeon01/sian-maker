<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_11/include/head.jsp" %>
  <title>온누리청년정책센터 | 온누리시 청년 정책 통합 플랫폼</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_11/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_11/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_11/include/header.jsp" %>

  <main id="main">
    <h1 class="blind">온누리청년정책센터</h1>

    <%-- 1. 맞춤 정책 찾기 + 이번 주 마감 --%>
    <section class="hero" id="finder" aria-labelledby="hero-tit">
      <div class="inner hero_in">
        <div class="hero_main">
          <p class="hero_eye">온누리시에 사는 만 19–39세 청년이라면</p>
          <h2 class="hero_tit" id="hero-tit">조건 세 가지로<br>받을 수 있는 <em>청년정책</em>을 찾습니다</h2>
          <form class="fnd" id="fnd-form" novalidate>
            <div class="fnd_row">
              <div class="fld">
                <label class="fld_lbl" for="fnd-age">나이 (만)</label>
                <select class="input" id="fnd-age">
                  <option value="">전체</option>
                  <option value="22">19–24세</option>
                  <option value="27">25–29세</option>
                  <option value="32">30–34세</option>
                  <option value="37">35–39세</option>
                </select>
              </div>
              <div class="fld">
                <label class="fld_lbl" for="fnd-reg">사는 곳</label>
                <select class="input" id="fnd-reg">
                  <option value="">온누리시 전체</option>
                  <option value="east">동구</option>
                  <option value="west">서구</option>
                  <option value="south">남구</option>
                  <option value="north">북구</option>
                  <option value="center">중구</option>
                </select>
              </div>
            </div>
            <fieldset class="fnd_fs">
              <legend class="fld_lbl">관심 분야 <span class="txt_mute fw_reg">(여러 개 고를 수 있어요)</span></legend>
              <div class="fnd_chk" data-fnd-fields></div>
            </fieldset>
            <div class="fnd_res">
              <p aria-live="polite">지금 조건으로 신청할 수 있는 정책 <b class="txt_num" data-fnd-cnt>0</b>건</p>
              <button class="btn btn_pri" type="submit">결과 목록 보기
                <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 3v10M4 9l4 4 4-4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
              </button>
            </div>
          </form>
        </div>

        <section class="due" aria-labelledby="due-tit">
          <div class="due_head">
            <h2 class="due_tit" id="due-tit">이번 주 마감</h2>
            <p class="due_date txt_num" data-due-range></p>
          </div>
          <ol class="due_list" data-due aria-busy="true"></ol>
          <a class="due_more" href="#board">11월 정책 달력 보기
            <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
          </a>
        </section>
      </div>

      <nav class="inner quick" aria-label="바로가기">
        <ul class="quick_ul">
          <li><a href="#finder"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M15 15l5 5M8 10.5h5M10.5 8v5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>맞춤 정책 찾기</a></li>
          <li><a href="#programs"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 11l8-6.5 8 6.5V20H4z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><path d="M10 20v-5h4v5" fill="none" stroke="currentColor" stroke-width="1.7"/></svg>월세 지원 신청</a></li>
          <li><a href="#spaces"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="5.5" width="16" height="14" rx="1.5" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M4 10h16M8.5 3.5v4M15.5 3.5v4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>청년공간 예약</a></li>
          <li><a href="#" data-soon><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 3.5h9l3 3v14H6z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><path d="M9 11l2 2 4-4.5M9 17h6" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>신청 내역 조회</a></li>
          <li><a href="#" data-soon><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8.5" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M9.6 9.6a2.5 2.5 0 114 2c-.9.6-1.6 1.1-1.6 2.2M12 16.8v.1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>자주 묻는 질문</a></li>
          <li><a href="#" data-soon><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4.5 5.5h15v10h-8l-4.5 3.5v-3.5H4.5z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg>1:1 문의</a></li>
        </ul>
      </nav>
    </section>

    <%-- 2. 분야별 정책 (왼쪽 세로 탭 + 표) --%>
    <section class="sec sec_soft" id="fields" aria-labelledby="fld-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">분야별 정책</p>
            <h2 class="sec_tit" id="fld-tit">분야를 고르면 <em>마감이 가까운 순</em>으로 보여 드립니다</h2>
          </div>
          <p class="fld_cond" data-cond hidden></p>
        </div>
        <div class="pol" data-reveal data-reveal-delay="1">
          <div class="pol_tabs" role="tablist" aria-label="정책 분야" aria-orientation="vertical" data-pol-tabs></div>
          <div class="pol_pn" id="pol-panel" role="tabpanel" tabindex="0">
            <table class="ptbl">
              <caption class="blind">분야별 청년정책: 정책명과 주관 기관, 대상 나이, 지원 내용, 신청 기간, 상태</caption>
              <colgroup><col><col class="w_15"><col class="w_25"><col class="w_15"><col class="w_10"></colgroup>
              <thead>
                <tr>
                  <th scope="col">정책명 · 주관</th>
                  <th scope="col">대상</th>
                  <th scope="col">지원 내용</th>
                  <th scope="col">신청 기간</th>
                  <th scope="col">상태</th>
                </tr>
              </thead>
              <tbody data-pol aria-live="polite"></tbody>
            </table>
            <p class="pol_more" data-pol-more hidden><a class="btn btn_line" href="#" data-soon>마감 순 정책 <b class="txt_num">0</b>건 모두 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></p>
          </div>
        </div>
      </div>
    </section>

    <%-- 3. 모집 중인 지원사업 (카드 슬라이드) --%>
    <section class="sec" id="programs" aria-labelledby="prg-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">지원사업 모집</p>
            <h2 class="sec_tit" id="prg-tit">지금 <em>접수 중인</em> 지원사업 6건</h2>
            <p class="sec_desc">신청은 로그인 후 온라인으로 받습니다. 서류는 사업마다 다르니 공고문을 먼저 확인하세요.</p>
          </div>
          <div class="sl_ctrl" data-target="prg-rail">
            <p class="sl_cnt" aria-hidden="true"><b data-current>01</b> / <span data-total>01</span></p>
            <button class="sq_btn" type="button" data-prev aria-label="이전 사업"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="sq_btn" type="button" data-next aria-label="다음 사업"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </div>
        <div data-reveal data-reveal-delay="1">
          <div class="slider" id="prg-rail" data-list="programs" aria-label="모집 중인 지원사업" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 4. 청년공간 오늘 예약 현황 --%>
    <section class="sec on_dark" id="spaces" aria-labelledby="spc-tit">
      <div class="inner spc">
        <div class="spc_side" data-reveal>
          <p class="sec_eye">청년공간</p>
          <h2 class="sec_tit" id="spc-tit">오늘 비어 있는<br><em>공간</em>을 바로 예약하세요</h2>
          <p class="sec_desc">온누리청년허브 1–5층 · 만 19–39세 회원 누구나 무료. 하루 최대 2타임까지 예약할 수 있습니다.</p>
          <ul class="spc_lgd" aria-label="표시 설명">
            <li><span class="slot slot_ok">가능</span> 바로 예약</li>
            <li><span class="slot slot_few">1자리</span> 곧 마감</li>
            <li><span class="slot slot_end">마감</span> 예약 불가</li>
          </ul>
          <a class="btn btn_inv" href="#" data-soon>공간 안내 · 사진 보기
            <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
          </a>
        </div>
        <div class="spc_main" data-reveal data-reveal-delay="1">
          <p class="spc_day"><b class="txt_num" data-spc-day></b> 기준 · 10분마다 갱신</p>
          <div class="stbl_wrap" tabindex="0" role="region" aria-label="오늘 청년공간 예약 현황 표">
            <table class="stbl">
              <caption class="blind">오늘 청년공간 시간대별 예약 현황. 가능한 칸을 누르면 예약 화면으로 이동합니다.</caption>
              <thead data-spc-head></thead>
              <tbody data-spc aria-busy="true"></tbody>
            </table>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 소통마당 + 정책 달력 --%>
    <section class="sec" id="board" aria-labelledby="brd-tit">
      <div class="inner brd">
        <div class="brd_main" data-reveal>
          <div class="brd_head">
            <h2 class="brd_tit" id="brd-tit">소통마당</h2>
            <div class="tabs" role="tablist" aria-label="게시판">
              <button class="tabs_btn" type="button" role="tab" id="tab-notices" aria-selected="true" aria-controls="panel-notices">공지사항</button>
              <button class="tabs_btn" type="button" role="tab" id="tab-events" aria-selected="false" aria-controls="panel-events" tabindex="-1">행사 · 프로그램</button>
              <button class="tabs_btn" type="button" role="tab" id="tab-resources" aria-selected="false" aria-controls="panel-resources" tabindex="-1">자료실</button>
            </div>
          </div>
          <div id="panel-notices" role="tabpanel" aria-labelledby="tab-notices"><ul class="post_list" data-board="notices" aria-busy="true"></ul></div>
          <div id="panel-events" role="tabpanel" aria-labelledby="tab-events" hidden><ul class="post_list" data-board="events" aria-busy="true"></ul></div>
          <div id="panel-resources" role="tabpanel" aria-labelledby="tab-resources" hidden><ul class="post_list" data-board="resources" aria-busy="true"></ul></div>
          <a class="link_more" href="#" data-soon>소통마당 전체 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <section class="cal" aria-labelledby="cal-tit" data-reveal data-reveal-delay="1">
          <h2 class="cal_tit" id="cal-tit">정책 달력</h2>
          <div data-cal></div>
        </section>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_11/include/footer.jsp" %>
</body>
</html>
