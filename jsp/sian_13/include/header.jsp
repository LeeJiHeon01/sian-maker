<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 13 헤더 — 컨테이너 폭 한 줄, 위에 붙어서 따라옴 (data-hd="sticky", 스크롤하면 아래 선이 그림자로).
     메뉴 이름 위에 01–06 번호. 하위 메뉴: 항목 아래로 떨어지는 판 (왼쪽 하위 목록 + 오른쪽 "지금 상황" 한 칸).
     전체 메뉴: 화면 가운데 뜨는 사이트맵 창 (데스크톱에서도, data-sitemap). 1180px 이하는 같은 창이 전체 화면.
     통합검색: 헤더 아래로 펼쳐지는 띠. 메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="sticky">
  <div class="inner hd_in">
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp">
      <svg class="logo_mark" viewBox="0 0 40 40" aria-hidden="true">
        <rect class="logo_bg" width="40" height="40" rx="4"/>
        <path class="logo_cel" d="M9 9h6v6H9zM17 9h6v6h-6zM9 17h6v6H9zM17 17h6v6h-6zM9 25h6v6H9z"/>
        <path class="logo_hot" d="M25 25h6v6h-6z"/>
      </svg>
      <span class="logo_txt">
        <span class="logo_name">한빛시 청년창업지원센터</span>
        <span class="logo_sub">HANBIT YOUTH STARTUP CENTER</span>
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
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about"><span class="gnb_no" aria-hidden="true">01</span>센터소개</button>
            <div class="gnb_sub" id="gnb-about">
              <ul class="gnb_list">
                <li><a href="#" data-soon>인사말</a></li>
                <li><a href="#" data-soon>시설 안내</a></li>
                <li><a href="#" data-soon>오시는 길</a></li>
              </ul>
              <a class="gnb_pick" href="#" data-soon><small>찾아오는 길</small><b>한빛역 3번 출구에서 걸어서 4분, 창업로 45</b></a>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-biz"><span class="gnb_no" aria-hidden="true">02</span>지원사업</button>
            <div class="gnb_sub" id="gnb-biz">
              <ul class="gnb_list">
                <li><a href="#biz">사업 공고</a></li>
                <li><a href="#" data-soon>사업 신청</a></li>
              </ul>
              <a class="gnb_pick" href="#biz"><small>접수 중 공고 5건</small><b>가장 빠른 마감: 법률 · 세무 전문가 상담, 11월 30일</b></a>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-edu"><span class="gnb_no" aria-hidden="true">03</span>교육·행사</button>
            <div class="gnb_sub" id="gnb-edu">
              <ul class="gnb_list">
                <li><a href="#edu">교육과정</a></li>
                <li><a href="#news">행사 일정</a></li>
              </ul>
              <a class="gnb_pick" href="#edu"><small>12월 모집 과정 6개</small><b>창업 기초 8주 과정 12기, 남은 자리 6석</b></a>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-rsv"><span class="gnb_no" aria-hidden="true">04</span>공간예약</button>
            <div class="gnb_sub" id="gnb-rsv">
              <ul class="gnb_list">
                <li><a href="#rsv">회의실 예약</a></li>
                <li><a href="#rsv">스튜디오 예약</a></li>
              </ul>
              <a class="gnb_pick" href="#rsv"><small>회원 무료 · 하루 4시간</small><b>오늘 예약 가능한 시간 확인하기</b></a>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-comm"><span class="gnb_no" aria-hidden="true">05</span>커뮤니티</button>
            <div class="gnb_sub" id="gnb-comm">
              <ul class="gnb_list">
                <li><a href="#news">공지사항</a></li>
                <li><a href="#news">자료실</a></li>
                <li><a href="#" data-soon>FAQ</a></li>
                <li><a href="#" data-soon>1:1 문의</a></li>
              </ul>
              <a class="gnb_pick" href="#" data-soon><small>1:1 문의</small><b>평일 기준 하루 안에 담당자가 답변합니다</b></a>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my"><span class="gnb_no" aria-hidden="true">06</span>마이페이지</button>
            <div class="gnb_sub" id="gnb-my">
              <ul class="gnb_list">
                <li><a href="#" data-soon>신청 내역</a></li>
                <li><a href="#" data-soon>예약 내역</a></li>
                <li><a href="#" data-soon>정보 수정</a></li>
                <li><a href="#" data-soon>회원 탈퇴</a></li>
              </ul>
              <a class="gnb_pick" href="#" data-soon><small>로그인 후 이용</small><b>신청한 사업의 심사 단계를 확인합니다</b></a>
            </div>
          </li>
        </ul>
        <div class="nav_foot">
          <p class="nav_call"><span>창업 상담</span><a class="txt_num" href="tel:042-719-3500">042-719-3500</a><small>평일 09–18시</small></p>
          <div class="nav_acnt">
            <a class="btn btn_line" href="#" data-soon>로그인</a>
            <a class="btn btn_pri" href="#" data-soon>회원가입</a>
          </div>
        </div>
      </div>
    </nav>

    <div class="hd_act">
      <button class="hd_srch" type="button" data-modal-open="srch-modal" aria-label="통합검색 열기">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </button>
      <ul class="hd_acnt">
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
      </ul>
      <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
        <span class="hd_bars" aria-hidden="true"><i></i><i></i><i></i></span><span class="hd_mtxt">전체 메뉴</span>
      </button>
    </div>
  </div>
</header>

<%-- 통합검색 (헤더 아래로 펼쳐지는 띠) --%>
<div class="modal srch" id="srch-modal" role="dialog" aria-modal="true" aria-labelledby="srch-tit">
  <div class="srch_box">
    <div class="inner srch_in">
      <div class="srch_top">
        <h2 class="srch_tit" id="srch-tit">통합검색</h2>
        <button class="srch_x" type="button" data-modal-close aria-label="통합검색 닫기">
          <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
        </button>
      </div>
      <form class="srch_form" role="search" data-srch>
        <span class="sel">
          <label class="blind" for="srch-cat">검색 범위</label>
          <select class="sel_in" id="srch-cat">
            <option>전체</option>
            <option>지원사업</option>
            <option>교육 · 행사</option>
            <option>공지 · 자료실</option>
          </select>
        </span>
        <label class="blind" for="srch-q">검색어</label>
        <input class="srch_q" id="srch-q" type="search" placeholder="예) 예비창업패키지, 회의실, 사업계획서 양식" autocomplete="off">
        <button class="btn btn_pri srch_go" type="submit">검색</button>
      </form>
      <p class="srch_lbl">많이 찾는 말</p>
      <ul class="srch_tags">
        <li><a href="#biz" data-modal-close>예비창업패키지</a></li>
        <li><a href="#rsv" data-modal-close>회의실 예약</a></li>
        <li><a href="#news" data-modal-close>사업계획서 양식</a></li>
        <li><a href="#edu" data-modal-close>IR 피칭</a></li>
        <li><a href="#biz" data-modal-close>입주기업 모집</a></li>
      </ul>
    </div>
  </div>
</div>
