<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 12 헤더 — "2단: 얇은 공지 줄 + 메인 바", 내리면 숨고 올리면 나온다 (data-hd="smart").
     하위 메뉴: 메뉴 하나에 올리면 7개 메뉴의 하위 항목이 한 판(연한 초록)에 모두 펼쳐지는 메가 메뉴.
     전체 메뉴: 오른쪽에서 나오는 넓은 판 — 사이트맵 2열 (데스크톱에서도, data-sitemap).
     메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="smart">
  <div class="hd_util">
    <div class="inner hd_utl_in">
      <p class="hd_note"><span class="hd_ntag">공지</span><a href="#notice">12월 청년공간 휴관일 안내 (12. 25 · 12. 31)</a></p>
      <ul class="hd_links">
        <li><a href="#" data-soon>센터 소개</a></li>
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
      </ul>
    </div>
  </div>
  <div class="hd_bar">
    <div class="inner hd_bar_in">
      <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp">
        <svg class="logo_mark" viewBox="0 0 44 44" aria-hidden="true">
          <circle class="logo_bg" cx="22" cy="22" r="22"/>
          <path class="logo_leaf" d="M22 33V19m0 0c0-5 3.5-8.5 9-8.5 0 5.5-3.5 8.5-9 8.5zm0 4c0-4-3-7-7.5-7 0 4.5 3 7 7.5 7z"/>
        </svg>
        <span class="logo_txt">
          <span class="logo_name">온누리청년정책센터</span>
          <span class="logo_sub">ONNURI YOUTH POLICY CENTER</span>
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
              <ul class="gnb_sub" id="gnb-about">
                <li><a href="#" data-soon>센터 소개</a></li>
                <li><a href="#" data-soon>인사말</a></li>
                <li><a href="#" data-soon>조직 · 연락처</a></li>
                <li><a href="#" data-soon>오시는 길</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-policy">청년정책</button>
              <ul class="gnb_sub" id="gnb-policy">
                <li><a href="#" data-soon>맞춤 정책 찾기</a></li>
                <li><a href="#" data-soon>분야별 정책</a></li>
                <li><a href="#" data-soon>정책 달력</a></li>
                <li><a href="#stories">정책 소식</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-prog">지원사업</button>
              <ul class="gnb_sub" id="gnb-prog">
                <li><a href="#programs">모집 중인 사업</a></li>
                <li><a href="#" data-soon>온라인 신청</a></li>
                <li><a href="#" data-soon>선정 결과</a></li>
                <li><a href="#" data-soon>신청 내역 조회</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-space">청년공간</button>
              <ul class="gnb_sub" id="gnb-space">
                <li><a href="#spaces">공간 안내</a></li>
                <li><a href="#spaces">공간 예약</a></li>
                <li><a href="#" data-soon>예약 현황</a></li>
                <li><a href="#" data-soon>이용 안내</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-comm">소통마당</button>
              <ul class="gnb_sub" id="gnb-comm">
                <li><a href="#notice">공지사항</a></li>
                <li><a href="#week">행사 · 프로그램</a></li>
                <li><a href="#" data-soon>청년 제안</a></li>
                <li><a href="#" data-soon>자주 묻는 질문</a></li>
                <li><a href="#" data-soon>1:1 문의</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-data">자료실</button>
              <ul class="gnb_sub" id="gnb-data">
                <li><a href="#" data-soon>정책 자료집</a></li>
                <li><a href="#" data-soon>서식 자료</a></li>
                <li><a href="#stories">카드뉴스</a></li>
                <li><a href="#" data-soon>영상</a></li>
              </ul>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my">마이페이지</button>
              <ul class="gnb_sub" id="gnb-my">
                <li><a href="#" data-soon>신청 내역</a></li>
                <li><a href="#" data-soon>공간 예약 내역</a></li>
                <li><a href="#" data-soon>관심 정책</a></li>
                <li><a href="#" data-soon>정보 수정</a></li>
              </ul>
            </li>
          </ul>
          <div class="nav_foot">
            <p class="nav_call"><span>청년 상담</span><a class="txt_num" href="tel:1577-0000">1577-0000</a><small>평일 09–18시</small></p>
            <div class="nav_acnt">
              <a class="btn btn_line" href="#" data-soon>로그인</a>
              <a class="btn btn_pri" href="#" data-soon>회원가입</a>
            </div>
          </div>
        </div>
      </nav>

      <div class="hd_act">
        <button class="hd_srch" type="button" data-modal-open="srch-modal">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
          <span>정책 · 공간 검색</span>
        </button>
        <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="6" cy="6" r="2"/><circle cx="12" cy="6" r="2"/><circle cx="18" cy="6" r="2"/><circle cx="6" cy="12" r="2"/><circle cx="12" cy="12" r="2"/><circle cx="18" cy="12" r="2"/><circle cx="6" cy="18" r="2"/><circle cx="12" cy="18" r="2"/><circle cx="18" cy="18" r="2"/></svg>
        </button>
      </div>
      <div class="mega_inf" aria-hidden="true">
        <p class="mega_tit">청년 상담 창구</p>
        <p class="mega_tel txt_num">1577-0000</p>
        <p class="mega_txt">평일 09–18시 · 청년공간은<br>평일 22시, 토요일 18시까지</p>
      </div>
    </div>
  </div>
</header>

<%-- 통합검색 창 (아래에서 올라오는 판) --%>
<div class="modal srch" id="srch-modal" role="dialog" aria-modal="true" aria-labelledby="srch-tit">
  <div class="srch_box">
    <div class="srch_top">
      <h2 class="srch_tit" id="srch-tit">정책 · 공간 검색</h2>
      <button class="srch_x" type="button" data-modal-close aria-label="검색 창 닫기">
        <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
      </button>
    </div>
    <form class="srch_form" role="search" data-srch>
      <label class="blind" for="srch-q">검색어</label>
      <input class="srch_q" id="srch-q" type="search" placeholder="예) 월세, 촬영 스튜디오, 면접" autocomplete="off">
      <button class="srch_go" type="submit" aria-label="검색">
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
    </form>
    <p class="srch_lbl">이번 주 많이 찾은 말</p>
    <ol class="srch_rank">
      <li><a href="#programs" data-modal-close><b class="txt_num">1</b>월세 지원</a></li>
      <li><a href="#week" data-modal-close><b class="txt_num">2</b>취업 사진</a></li>
      <li><a href="#programs" data-modal-close><b class="txt_num">3</b>내일저축</a></li>
      <li><a href="#spaces" data-modal-close><b class="txt_num">4</b>스터디룸</a></li>
    </ol>
  </div>
</div>
