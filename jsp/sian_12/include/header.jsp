<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 12 헤더 — 2단: 위 짙은 보라 "센터 고르기" 줄(사이트 전체 거르기, App.store에 기억) + 아래 흰 메인 바.
     스크롤: 붙어서 따라오며 위 줄이 접히고 메인 바가 낮아짐 (data-hd="shrink").
     하위 메뉴: 헤더 아래 전체 폭 연보라 가로 띠. 전체 메뉴: 위에서 내려오는 둥근 시트 (데스크톱에서도, data-sitemap).
     통합검색: 같은 시트 맨 위 칸 (메뉴 버튼 · 검색 버튼 모두 이 시트를 연다).
     메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="shrink">
  <div class="hd_top">
    <div class="inner hd_ti">
      <div class="ctr_pick" role="group" aria-label="센터 고르기 — 사이트 전체 목록이 고른 센터 기준으로 바뀝니다">
        <span class="ctr_lbl" aria-hidden="true"><i class="bx bx-map-pin"></i>센터</span>
        <button type="button" data-center-pick="all" aria-pressed="true">전체</button>
        <button type="button" data-center-pick="hb" aria-pressed="false">한빛</button>
        <button type="button" data-center-pick="eh" aria-pressed="false">은하강</button>
        <button type="button" data-center-pick="sm" aria-pressed="false">솔뫼</button>
      </div>
      <p class="hd_open" data-center-open>오늘 3곳 모두 운영 · 한빛 09:00–22:00</p>
      <ul class="hd_acct">
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
      </ul>
    </div>
  </div>

  <div class="hd_bar">
    <div class="inner hd_bi">
      <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp">
        <svg class="logo_mk" viewBox="0 0 40 40" aria-hidden="true">
          <rect class="logo_bg" width="40" height="40" rx="14"/>
          <path class="logo_rd" d="M7 27c6-1 8-9 14-9s7 6 12 5"/>
          <circle class="logo_pt" cx="21" cy="18" r="3.6"/>
        </svg>
        <span class="logo_txt"><b>한빛시 생활문화재단</b><small>생활문화센터 한빛 · 은하강 · 솔뫼</small></span>
      </a>

      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <div class="nav_pn">
          <div class="nav_top">
            <form class="srch" role="search" data-srch>
              <label class="blind" for="nav-q">공연 · 강좌 · 공간 통합검색</label>
              <i class="bx bx-search" aria-hidden="true"></i>
              <input class="srch_q" id="nav-q" type="search" placeholder="공연 · 강좌 · 공간 · 소식을 한 번에 찾기" autocomplete="off">
              <button class="btn btn_pri btn_sm" type="submit">검색</button>
            </form>
            <button class="nav_x" type="button" data-nav-close aria-label="전체 메뉴 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
          </div>
          <p class="srch_hot"><span>많이 찾는 말</span><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#rsv">밴드 연습실</a><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#shows">송년 음악회</a><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#course">물레 도자</a><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#week">12월 일정</a></p>
          <ul class="gnb">
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about">재단소개</button>
              <div class="gnb_sub" id="gnb-about">
                <div class="inner gnb_in">
                  <p class="gnb_tit">재단소개<small>한빛시 생활문화재단과 센터 3곳</small></p>
                  <ul class="gnb_list">
                    <li><a href="#" data-soon>인사말</a></li>
                    <li><a href="#" data-soon>연혁</a></li>
                    <li><a href="#" data-soon>조직도</a></li>
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#map">센터 안내</a></li>
                    <li><a href="#" data-soon>오시는 길</a></li>
                  </ul>
                </div>
              </div>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-show">공연·전시</button>
              <div class="gnb_sub" id="gnb-show">
                <div class="inner gnb_in">
                  <p class="gnb_tit">공연·전시<small>다목적홀 공연 예매 · 갤러리 전시</small></p>
                  <ul class="gnb_list">
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#shows">이달의 공연</a></li>
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#week">전시 안내</a></li>
                    <li><a href="#" data-soon>지난 행사 기록</a></li>
                  </ul>
                </div>
              </div>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-class">문화강좌</button>
              <div class="gnb_sub" id="gnb-class">
                <div class="inner gnb_in">
                  <p class="gnb_tit">문화강좌<small>분야 · 요일 · 센터별 시민 강좌</small></p>
                  <ul class="gnb_list">
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#course">강좌 목록</a></li>
                    <li><a href="#" data-soon>수강 신청</a></li>
                  </ul>
                </div>
              </div>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-rent">공간대관</button>
              <div class="gnb_sub" id="gnb-rent">
                <div class="inner gnb_in">
                  <p class="gnb_tit">공간대관<small>층 도면에서 방을 골라 날짜 · 시간 신청</small></p>
                  <ul class="gnb_list">
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#rsv">공간 둘러보기</a></li>
                    <li><a href="#" data-soon>대관 신청</a></li>
                    <li><a href="#" data-soon>대관 현황</a></li>
                  </ul>
                </div>
              </div>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-news">문화소식</button>
              <div class="gnb_sub" id="gnb-news">
                <div class="inner gnb_in">
                  <p class="gnb_tit">문화소식<small>공지 · 매거진 · 후기 · 자료실</small></p>
                  <ul class="gnb_list">
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#news">공지사항</a></li>
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#news">문화 매거진</a></li>
                    <li><a href="${pageContext.request.contextPath}/jsp/sian_12/index.jsp#review">시민 후기</a></li>
                    <li><a href="#" data-soon>자료실</a></li>
                  </ul>
                </div>
              </div>
            </li>
            <li class="gnb_item">
              <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my">마이페이지</button>
              <div class="gnb_sub" id="gnb-my">
                <div class="inner gnb_in">
                  <p class="gnb_tit">마이페이지<small>수강 · 대관 내역과 관심 행사</small></p>
                  <ul class="gnb_list">
                    <li><a href="#" data-soon>수강 내역</a></li>
                    <li><a href="#" data-soon>대관 내역</a></li>
                    <li><a href="#" data-soon>관심 행사</a></li>
                    <li><a href="#" data-soon>정보 수정</a></li>
                    <li><a href="#" data-soon>회원 탈퇴</a></li>
                  </ul>
                </div>
              </div>
            </li>
          </ul>
        </div>
      </nav>

      <div class="hd_act">
        <button class="hd_srch" type="button" data-open-sheet aria-label="통합검색 열기"><i class="bx bx-search" aria-hidden="true"></i></button>
        <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav"><i class="bx bx-grid-alt" aria-hidden="true"></i><span aria-hidden="true">메뉴</span></button>
      </div>
    </div>
  </div>
</header>
