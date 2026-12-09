<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>한결 AI 교육센터 | 시민 AI · 코딩 교육</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main">
    <h1 class="blind">한결 AI 교육센터 — 시민 누구나 듣는 AI · 코딩 교육</h1>

    <%-- 1. 메인 비주얼: 민트 바탕 2단 (왼쪽 문구, 오른쪽 사진). 페이드 + 자동 넘김 + 정지 버튼 --%>
    <section class="hero" aria-roledescription="carousel" aria-label="주요 안내">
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
                  <a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseDetail.jsp?id=2#plan">커리큘럼</a>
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

    <%-- 2. 바로가기 --%>
    <nav class="qk" aria-label="바로가기">
      <div class="inner">
        <ul class="qk_list">
          <li data-reveal><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><circle class="qi_fill" cx="21" cy="21" r="13"/><circle class="qi_line" cx="21" cy="21" r="13"/><path class="qi_accent" d="M30.5 30.5L41 41"/><path class="qi_accent" d="M16 21h10M21 16v10"/></svg></span>
            <span class="qk_lbl">과정 찾기</span><span class="qk_sub">대상 · 수준별</span>
          </a></li>
          <li data-reveal data-reveal-delay="1"><a class="qk_link" href="#apply">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect class="qi_fill" x="10" y="6" width="28" height="36" rx="5"/><rect class="qi_line" x="10" y="6" width="28" height="36" rx="5"/><path class="qi_line" d="M17 16h14M17 23h9"/><path class="qi_accent" d="M18 32l4 4 9-9"/></svg></span>
            <span class="qk_lbl">수강 신청</span><span class="qk_sub">3분이면 끝</span>
          </a></li>
          <li data-reveal data-reveal-delay="2"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourseList.jsp">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect class="qi_fill" x="6" y="10" width="36" height="24" rx="4"/><rect class="qi_line" x="6" y="10" width="36" height="24" rx="4"/><path class="qi_line" d="M16 40h16M24 34v6"/><path class="qi_accent" d="M21 17.5v9l7-4.5z"/></svg></span>
            <span class="qk_lbl">내 강의실</span><span class="qk_sub">출석 · 자료</span>
          </a></li>
          <li data-reveal data-reveal-delay="3"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_2/learn/cert/certList.jsp">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect class="qi_fill" x="7" y="8" width="34" height="26" rx="4"/><rect class="qi_line" x="7" y="8" width="34" height="26" rx="4"/><path class="qi_line" d="M14 16h14M14 22h9"/><circle class="qi_accent" cx="33" cy="30" r="6"/><path class="qi_accent" d="M30 35l-2 7 5-3 5 3-2-7"/></svg></span>
            <span class="qk_lbl">수료증 발급</span><span class="qk_sub">PDF 바로 받기</span>
          </a></li>
          <li data-reveal data-reveal-delay="4"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_2/learn/laptop/laptopForm.jsp">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect class="qi_fill" x="8" y="12" width="32" height="20" rx="3"/><rect class="qi_line" x="8" y="12" width="32" height="20" rx="3"/><path class="qi_line" d="M4 36h40"/><path class="qi_accent" d="M19 20l-3 2 3 2M29 20l3 2-3 2M25.5 18.5l-3 7"/></svg></span>
            <span class="qk_lbl">노트북 대여</span><span class="qk_sub">수강생 무료</span>
          </a></li>
          <li data-reveal data-reveal-delay="4"><a class="qk_link" href="#faq-title">
            <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><path class="qi_fill" d="M8 12a4 4 0 014-4h24a4 4 0 014 4v16a4 4 0 01-4 4H22l-8 7v-7h-2a4 4 0 01-4-4z"/><path class="qi_line" d="M8 12a4 4 0 014-4h24a4 4 0 014 4v16a4 4 0 01-4 4H22l-8 7v-7h-2a4 4 0 01-4-4z"/><path class="qi_accent" d="M20 16.5a4 4 0 117 2.7c-1.4 1-3 1.8-3 3.8"/><circle class="qi_dot" cx="24" cy="27" r="1.8"/></svg></span>
            <span class="qk_lbl">자주 묻는 질문</span><span class="qk_sub">처음이라면</span>
          </a></li>
        </ul>
      </div>
    </nav>

    <%-- 3. 모집 중인 과정 --%>
    <section class="sec crss" id="courses" aria-labelledby="courses-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <h2 class="sec_tit" id="courses-title">지금 모집 중인 <em>과정</em></h2>
            <p class="sec_desc">12월 개강 과정을 접수하고 있어요. 한결시 거주 · 재직 · 재학자는 수강료가 없습니다.</p>
          </div>
          <div class="sec_side">
            <div class="sl_ctrl" data-target="course-rail">
              <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
              <button class="rnd_btn" type="button" data-prev aria-label="이전 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="rnd_btn" type="button" data-next aria-label="다음 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </div>
        <div class="crss_flt" data-reveal data-reveal-delay="1">
          <div class="chips" role="group" aria-label="수준별 보기" data-course-filter>
            <button class="chip" type="button" aria-pressed="true" data-level="all">전체<span class="chip_cnt" data-count="all"></span></button>
            <button class="chip" type="button" aria-pressed="false" data-level="intro">입문<span class="chip_cnt" data-count="intro"></span></button>
            <button class="chip" type="button" aria-pressed="false" data-level="apply">활용<span class="chip_cnt" data-count="apply"></span></button>
            <button class="chip" type="button" aria-pressed="false" data-level="pro">실무<span class="chip_cnt" data-count="pro"></span></button>
          </div>
          <label class="crss_save chk">
            <input type="checkbox" data-saved-only>
            <span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
            찜한 과정만 <span class="txt_num" data-saved-count>(0)</span>
          </label>
        </div>
        <div data-reveal data-reveal-delay="2">
          <div class="slider" id="course-rail" data-list="courses" aria-label="모집 중인 과정 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 4. 수강 신청 (숲색 띠): 왼쪽 절차, 오른쪽 빠른 신청 폼 --%>
    <section class="sec apply on_dark" id="apply" aria-labelledby="apply-title">
      <div class="inner ap_grid">
        <div class="ap_intro" data-reveal>
          <h2 class="sec_tit" id="apply-title">신청은 <em>3분이면</em> 끝나요</h2>
          <p class="sec_desc">회원가입 없이 휴대전화 번호만으로 신청할 수 있습니다. 정원은 접수 순서대로 채우고, 개강 5일 전에 문자로 알려드려요.</p>
          <ol class="steps">
            <li><b class="steps_no txt_num">1</b><div><h3>과정 고르기</h3><p>대상과 요일, 시간을 보고 하나를 고릅니다.</p></div></li>
            <li><b class="steps_no txt_num">2</b><div><h3>신청서 작성</h3><p>이름 · 휴대전화 · 거주 구분만 입력해요.</p></div></li>
            <li><b class="steps_no txt_num">3</b><div><h3>선정 문자 받기</h3><p>개강 5일 전, 선정 여부와 강의실을 안내합니다.</p></div></li>
            <li><b class="steps_no txt_num">4</b><div><h3>첫 수업 출석</h3><p>노트북이 없으면 첫날 교육장에서 빌려 드려요.</p></div></li>
          </ol>
          <p class="ap_call">전화 신청도 받아요 <a class="txt_num" href="tel:031-555-0240">031-555-0240</a></p>
        </div>

        <div class="apc" data-reveal data-reveal-delay="1">
          <form class="apf" novalidate data-apply-form>
            <h3 class="apc_tit">빠른 수강 신청</h3>
            <div class="fld" data-field="course">
              <label class="fld_lbl" for="ap-course">신청 과정</label>
              <select class="input" id="ap-course" name="course" aria-describedby="ap-course-err">
                <option value="">과정을 선택하세요</option>
              </select>
              <p class="fld_err" id="ap-course-err" hidden></p>
            </div>
            <div class="apf_row">
              <div class="fld" data-field="name">
                <label class="fld_lbl" for="ap-name">이름</label>
                <input class="input" id="ap-name" name="name" type="text" autocomplete="name" placeholder="홍길동" aria-describedby="ap-name-err">
                <p class="fld_err" id="ap-name-err" hidden></p>
              </div>
              <div class="fld" data-field="phone">
                <label class="fld_lbl" for="ap-phone">휴대전화</label>
                <input class="input txt_num" id="ap-phone" name="phone" type="tel" inputmode="numeric" autocomplete="tel" placeholder="010-1234-5678" aria-describedby="ap-phone-err">
                <p class="fld_err" id="ap-phone-err" hidden></p>
              </div>
            </div>
            <fieldset class="fld apf_grp" data-field="resident" aria-describedby="ap-resident-err">
              <legend class="fld_lbl">거주 구분</legend>
              <div class="apf_rdo">
                <label class="chk chk_radio"><input type="radio" name="resident" value="거주"><span class="chk_box"></span>한결시 거주</label>
                <label class="chk chk_radio"><input type="radio" name="resident" value="재직 · 재학"><span class="chk_box"></span>재직 · 재학</label>
                <label class="chk chk_radio"><input type="radio" name="resident" value="그 외"><span class="chk_box"></span>그 외 (수강료 3만 원)</label>
              </div>
              <p class="fld_err" id="ap-resident-err" hidden></p>
            </fieldset>
            <div class="fld apf_agree" data-field="agree">
              <label class="chk">
                <input type="checkbox" name="agree" aria-describedby="ap-agree-err">
                <span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
                <span>[필수] 개인정보 수집 · 이용에 동의합니다. 이름과 휴대전화는 선정 안내에만 쓰고 수료 후 1년 뒤 파기합니다. <a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp">전문 보기</a></span>
              </label>
              <p class="fld_err" id="ap-agree-err" hidden></p>
            </div>
            <button class="btn btn_pri apf_sbm" type="submit">신청서 제출</button>
          </form>

          <div class="apd" data-apply-done hidden tabindex="-1">
            <span class="apd_icon" aria-hidden="true"><svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22"/><path d="M14 24.5l7 7 13-14" fill="none" stroke-width="3.4" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
            <h3 class="apd_tit" data-done-title>신청이 접수됐어요</h3>
            <p class="apd_desc" data-done-desc></p>
            <dl class="apd_sum" data-done-summary></dl>
            <div class="apd_act">
              <a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/apply/check/applyList.jsp">신청 내역 확인</a>
              <button class="btn btn_pri" type="button" data-apply-again>다른 과정 신청</button>
            </div>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 교육 일정 + 공지 · FAQ --%>
    <section class="sec sec_soft brd" id="schedule" aria-label="교육 일정과 공지">
      <div class="inner brd_grid">
        <div class="cal" data-reveal aria-labelledby="cal-title">
          <div class="cal_head">
            <h2 class="cal_tit" id="cal-title">교육 일정</h2>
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

        <div class="brd_side" data-reveal data-reveal-delay="1">
          <div class="brd_head">
            <h2 class="brd_tit">센터 소식</h2>
            <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">전체 공지 <span><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          </div>
          <ul class="ntc_list" data-board="notices" aria-busy="true"></ul>

          <h2 class="brd_tit brd_faq" id="faq-title">처음 오셨나요?</h2>
          <div class="acc" data-faq></div>
        </div>
      </div>
    </section>

    <%-- 6. 수료생 후기 --%>
    <section class="sec rvs" id="reviews" aria-labelledby="reviews-title">
      <div class="inner rvs_grid">
        <div class="rvs_intro" data-reveal>
          <h2 class="sec_tit" id="reviews-title">수료생이 <em>직접</em> 남긴 이야기</h2>
          <p class="sec_desc">올해 1,284명이 과정을 마쳤고, 수료 설문 만족도는 평균 4.8점(5점 만점)이었습니다.</p>
          <div class="sl_ctrl" data-target="review-rail">
            <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
            <button class="rnd_btn" type="button" data-prev aria-label="이전 후기"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="rnd_btn" type="button" data-next aria-label="다음 후기"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
          <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_2/community/review/reviewList.jsp">후기 전체 보기 <span><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="rvs_rail" data-reveal data-reveal-delay="1">
          <div class="slider" id="review-rail" data-list="reviews" aria-label="수료생 후기 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>

</body>
</html>
