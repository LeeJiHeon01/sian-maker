<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 11 헤더 — "컨테이너 폭 한 줄 + 줄어드는 헤더"
     처음 88px → 스크롤하면 64px로 줄어 위에 붙는다 (data-hd="shrink").
     하위 메뉴: 메뉴 항목 바로 아래 작은 카드. 전체 메뉴: 왼쪽에서 나오는 서랍(데스크톱에서도, data-sitemap).
     통합검색은 돋보기 버튼 → 검색 창(App.openModal). 메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="shrink">
  <div class="inner hd_in">
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_11/index.jsp">
      <svg class="logo_mark" viewBox="0 0 40 40" aria-hidden="true">
        <rect class="logo_bg" width="40" height="40" rx="6"/>
        <path class="logo_ln" d="M9 27.5c4-8 8.5-12 11-12s7 4 11 12" />
        <circle class="logo_dot" cx="20" cy="11" r="3.4"/>
      </svg>
      <span class="logo_txt">
        <span class="logo_name">온누리청년정책센터</span>
        <span class="logo_sub">온누리시 청년 정책 통합 플랫폼</span>
      </span>
    </a>

    <nav class="nav" id="site-nav" aria-label="주 메뉴">
      <div class="nav_pn">
        <div class="nav_top">
          <p class="nav_tit" aria-hidden="true">전체 메뉴</p>
          <button class="nav_x" type="button" data-nav-close aria-label="전체 메뉴 닫기">
            <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
          </button>
        </div>
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about">기관소개</button>
            <div class="gnb_sub" id="gnb-about">
              <p class="gnb_desc">센터가 하는 일과 찾아오는 길</p>
              <ul>
                <li><a href="#" data-soon>센터 소개</a></li>
                <li><a href="#" data-soon>인사말</a></li>
                <li><a href="#" data-soon>조직 · 연락처</a></li>
                <li><a href="#" data-soon>오시는 길</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-policy">청년정책</button>
            <div class="gnb_sub" id="gnb-policy">
              <p class="gnb_desc">나이 · 사는 곳 · 관심 분야로 찾기</p>
              <ul>
                <li><a href="#finder">맞춤 정책 찾기</a></li>
                <li><a href="#fields">분야별 정책</a></li>
                <li><a href="#board">정책 달력</a></li>
                <li><a href="#" data-soon>정책 소식</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-prog">지원사업</button>
            <div class="gnb_sub" id="gnb-prog">
              <p class="gnb_desc">모집 중인 사업 신청 · 결과 확인</p>
              <ul>
                <li><a href="#programs">모집 중인 사업</a></li>
                <li><a href="#" data-soon>온라인 신청</a></li>
                <li><a href="#" data-soon>선정 결과</a></li>
                <li><a href="#" data-soon>신청 내역 조회</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-space">청년공간</button>
            <div class="gnb_sub" id="gnb-space">
              <p class="gnb_desc">스터디룸 · 세미나실 · 촬영실 예약</p>
              <ul>
                <li><a href="#" data-soon>공간 안내</a></li>
                <li><a href="#spaces">공간 예약</a></li>
                <li><a href="#spaces">예약 현황</a></li>
                <li><a href="#" data-soon>이용 안내</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-comm">소통마당</button>
            <div class="gnb_sub" id="gnb-comm">
              <p class="gnb_desc">공지 · 행사 · 묻고 답하기</p>
              <ul>
                <li><a href="#board">공지사항</a></li>
                <li><a href="#board">행사 · 프로그램</a></li>
                <li><a href="#" data-soon>청년 제안</a></li>
                <li><a href="#" data-soon>자주 묻는 질문</a></li>
                <li><a href="#" data-soon>1:1 문의</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-data">자료실</button>
            <div class="gnb_sub" id="gnb-data">
              <p class="gnb_desc">안내서 · 서식 · 카드뉴스 내려받기</p>
              <ul>
                <li><a href="#board">정책 자료집</a></li>
                <li><a href="#" data-soon>서식 자료</a></li>
                <li><a href="#" data-soon>카드뉴스</a></li>
                <li><a href="#" data-soon>영상</a></li>
              </ul>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my">마이페이지</button>
            <div class="gnb_sub" id="gnb-my">
              <p class="gnb_desc">로그인 후 내 신청 · 예약 확인</p>
              <ul>
                <li><a href="#" data-soon>신청 내역</a></li>
                <li><a href="#" data-soon>공간 예약 내역</a></li>
                <li><a href="#" data-soon>관심 정책</a></li>
                <li><a href="#" data-soon>정보 수정</a></li>
              </ul>
            </div>
          </li>
        </ul>
        <div class="nav_foot">
          <a class="btn btn_line" href="#" data-soon>로그인</a>
          <a class="btn btn_pri" href="#" data-soon>회원가입</a>
          <p class="nav_call">청년 상담 <a class="txt_num" href="tel:1577-0000">1577-0000</a></p>
        </div>
      </div>
    </nav>

    <div class="hd_act">
      <ul class="hd_util">
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
      </ul>
      <button class="hd_ic" type="button" data-modal-open="srch-modal" aria-label="통합검색 열기">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </button>
      <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
        <span class="hd_bars" aria-hidden="true"><i></i><i></i><i></i></span>
        <span class="hd_mtxt" aria-hidden="true">전체메뉴</span>
      </button>
    </div>
  </div>
</header>

<%-- 통합검색 창 --%>
<div class="modal srch" id="srch-modal" role="dialog" aria-modal="true" aria-labelledby="srch-tit">
  <div class="srch_box">
    <h2 class="srch_tit" id="srch-tit">무엇을 찾고 있나요?</h2>
    <form class="srch_form" role="search" data-srch>
      <label class="blind" for="srch-q">검색어</label>
      <input class="input srch_q" id="srch-q" type="search" placeholder="정책 이름, 지원사업, 공간 이름" autocomplete="off">
      <button class="btn btn_pri" type="submit">검색</button>
    </form>
    <p class="srch_lbl">많이 찾는 검색어</p>
    <ul class="srch_hot">
      <li><a href="#programs" data-modal-close>월세 지원</a></li>
      <li><a href="#programs" data-modal-close>내일저축</a></li>
      <li><a href="#spaces" data-modal-close>면접 연습실</a></li>
      <li><a href="#programs" data-modal-close>창업 자금</a></li>
      <li><a href="#fields" data-modal-close>응시료</a></li>
    </ul>
    <button class="srch_x" type="button" data-modal-close aria-label="검색 창 닫기">
      <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
    </button>
  </div>
</div>
