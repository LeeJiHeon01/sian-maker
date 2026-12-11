<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 14 헤더 — 양끝까지 한 줄, 메인에서는 어두운 사진 위에 투명하게 얹히고 내리면 흰 바탕.
     스크롤: 내리면 숨고 올리면 나옴 (data-hd="smart").
     하위 메뉴: 올린 메뉴 하나만 보여 주는 전체 폭 판 (왼쪽 메뉴 설명 · 가운데 큰 링크 · 오른쪽 바로 신청 카드).
     전체 메뉴: 전체 화면 흰 판 — 왼쪽 1단계 큰 글자, 오른쪽 고른 메뉴의 하위 (데스크톱에서도, data-sitemap).
     통합검색: 가운데 뜨는 둥근 창. 메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="smart">
  <div class="hd_in">
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_14/index.jsp">
      <svg class="logo_mark" viewBox="0 0 40 40" aria-hidden="true">
        <rect class="logo_bg" width="40" height="40" rx="12"/>
        <path class="logo_stp" d="M9 29h7v-6h7v-6h8"/>
        <circle class="logo_dot" cx="31" cy="11" r="2.6"/>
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
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about">센터소개</button>
            <div class="gnb_sub" id="gnb-about">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">센터소개</p><p class="gnb_desc">한빛청년창업타운 1–5층, 만 39세 이하 창업자를 위한 공간과 사람이 있는 곳</p></div>
                <ul class="gnb_list">
                  <li><a href="#" data-soon>인사말</a></li>
                  <li><a href="#" data-soon>시설 안내</a></li>
                  <li><a href="#" data-soon>오시는 길</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>찾아오는 길</small><b>한빛역 3번 출구, 걸어서 4분</b></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-biz">지원사업</button>
            <div class="gnb_sub" id="gnb-biz">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">지원사업</p><p class="gnb_desc">사업화 자금 · 시제품 · 판로 · 지식재산 지원 공고를 보고 3단계 신청서로 신청합니다</p></div>
                <ul class="gnb_list">
                  <li><a href="#biz">사업 공고</a></li>
                  <li><a href="#" data-soon>사업 신청</a></li>
                </ul>
                <a class="gnb_card is_hot" href="#biz"><small>마감 임박 · D-3</small><b>2027 예비창업패키지 한빛 특화분야</b></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-edu">교육·행사</button>
            <div class="gnb_sub" id="gnb-edu">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">교육·행사</p><p class="gnb_desc">창업 기초부터 IR 피칭까지 무료 교육과정, 설명회 · 네트워킹 일정</p></div>
                <ul class="gnb_list">
                  <li><a href="#edu">교육과정</a></li>
                  <li><a href="#news">행사 일정</a></li>
                </ul>
                <a class="gnb_card" href="#edu"><small>12월 7일 개강</small><b>창업 기초 8주 과정 12기 · 남은 자리 6석</b></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-rsv">공간예약</button>
            <div class="gnb_sub" id="gnb-rsv">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">공간예약</p><p class="gnb_desc">회의실 · 세미나실 · 영상 스튜디오를 날짜와 시간을 골라 예약합니다. 회원 무료</p></div>
                <ul class="gnb_list">
                  <li><a href="#space">회의실 예약</a></li>
                  <li><a href="#space">스튜디오 예약</a></li>
                </ul>
                <a class="gnb_card" href="#space"><small>오늘 빈 시간</small><b>회의실 A 15시 · 영상 스튜디오 17시</b></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-comm">커뮤니티</button>
            <div class="gnb_sub" id="gnb-comm">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">커뮤니티</p><p class="gnb_desc">공지사항과 서식 자료, 자주 묻는 질문, 담당자에게 남기는 1:1 문의</p></div>
                <ul class="gnb_list">
                  <li><a href="#news">공지사항</a></li>
                  <li><a href="#news">자료실</a></li>
                  <li><a href="#faq">FAQ</a></li>
                  <li><a href="#" data-soon>1:1 문의</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>1:1 문의</small><b>평일 기준 하루 안에 답변합니다</b></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my">마이페이지</button>
            <div class="gnb_sub" id="gnb-my">
              <div class="gnb_in">
                <div class="gnb_info"><p class="gnb_tit">마이페이지</p><p class="gnb_desc">신청한 사업의 심사 단계, 예약한 공간, 회원 정보를 확인합니다</p></div>
                <ul class="gnb_list">
                  <li><a href="#" data-soon>신청 내역</a></li>
                  <li><a href="#" data-soon>예약 내역</a></li>
                  <li><a href="#" data-soon>정보 수정</a></li>
                  <li><a href="#" data-soon>회원 탈퇴</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>로그인 후 이용</small><b>회원가입은 3단계, 1분이면 끝납니다</b></a>
              </div>
            </div>
          </li>
        </ul>
        <div class="nav_foot">
          <p class="nav_call"><span>창업 상담</span><a class="txt_num" href="tel:042-719-3500">042-719-3500</a></p>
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
      <a class="hd_login" href="#" data-soon>로그인 · 회원가입</a>
      <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h10M4 17h16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </button>
    </div>
  </div>
</header>

<%-- 통합검색 (가운데 뜨는 둥근 창) --%>
<div class="modal srch" id="srch-modal" role="dialog" aria-modal="true" aria-labelledby="srch-tit">
  <div class="srch_box">
    <div class="srch_top">
      <h2 class="srch_tit" id="srch-tit">무엇을 찾으세요</h2>
      <button class="srch_x" type="button" data-modal-close aria-label="통합검색 닫기">
        <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
      </button>
    </div>
    <form class="srch_form" role="search" data-srch>
      <label class="blind" for="srch-q">검색어</label>
      <input class="srch_q" id="srch-q" type="search" placeholder="공고 · 교육 · 공간 · 자료를 한 번에 찾습니다" autocomplete="off">
      <button class="srch_go" type="submit" aria-label="검색">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </button>
    </form>
    <p class="srch_lbl">많이 찾는 말</p>
    <ol class="srch_rank">
      <li><a href="#biz" data-modal-close><b class="txt_num">1</b>예비창업패키지</a></li>
      <li><a href="#space" data-modal-close><b class="txt_num">2</b>영상 스튜디오</a></li>
      <li><a href="#news" data-modal-close><b class="txt_num">3</b>사업계획서 양식</a></li>
      <li><a href="#edu" data-modal-close><b class="txt_num">4</b>창업 기초 과정</a></li>
      <li><a href="#faq" data-modal-close><b class="txt_num">5</b>나이 기준</a></li>
    </ol>
  </div>
</div>
