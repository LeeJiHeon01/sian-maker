<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 15 헤더 — 신문 제호처럼 로고를 가운데 둔 3줄 (날짜 · 계정 줄 / 제호 / 메뉴 줄). 따라오지 않음 (data-hd="static").
     하위 메뉴: 메뉴 하나에 올려도 6개 메뉴의 하위가 한 판에 칸으로 펼쳐지는 메가 메뉴 (칸 사이 세로 먹선).
     전체 메뉴: 오른쪽 서랍 (데스크톱에서도, data-sitemap). 통합검색: 위에서 내려오는 와인색 판.
     메뉴를 추가하면 data-page 값을 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="static">
  <div class="hd_util">
    <div class="inner hd_ui">
      <p class="hd_date"><span data-today>2026. 11. 29. 일요일</span><span class="hd_live" data-today-cnt>이번 주 공연 3편</span></p>
      <ul class="hd_acct">
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
        <li><a href="#" data-soon>센터 안내</a></li>
      </ul>
    </div>
  </div>

  <div class="inner hd_mast">
    <p class="hd_call"><span>공연 · 대관 문의</span><a class="txt_num" href="tel:042-610-7000">042-610-7000</a></p>
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp">
      <span class="logo_en">HANBIT LIFE &amp; CULTURE FOUNDATION</span>
      <span class="logo_ko">한빛시 생활문화재단</span>
    </a>
    <div class="hd_act">
      <button class="hd_srch" type="button" data-modal-open="srch-modal"><i class="bx bx-search" aria-hidden="true"></i><span>검색</span></button>
      <button class="hd_menu" type="button" data-sitemap aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav"><i class="bx bx-menu" aria-hidden="true"></i><span aria-hidden="true">전체 메뉴</span></button>
    </div>
  </div>

  <nav class="nav" id="site-nav" aria-label="주 메뉴">
    <div class="nav_pn">
      <div class="nav_top">
        <p class="nav_tit" aria-hidden="true">전체 메뉴</p>
        <button class="nav_x" type="button" data-nav-close aria-label="전체 메뉴 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
      </div>
      <ul class="gnb inner">
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about"><span class="gnb_no txt_num" aria-hidden="true">01</span>재단소개</button>
          <div class="gnb_sub" id="gnb-about">
            <p class="gnb_desc">생활문화센터 3곳을 운영하는 시 출연 재단</p>
            <ul class="gnb_list">
              <li><a href="#" data-soon>인사말</a></li>
              <li><a href="#" data-soon>연혁</a></li>
              <li><a href="#" data-soon>조직도</a></li>
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#rent">센터 안내</a></li>
              <li><a href="#" data-soon>오시는 길</a></li>
            </ul>
          </div>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-show"><span class="gnb_no txt_num" aria-hidden="true">02</span>공연·전시</button>
          <div class="gnb_sub" id="gnb-show">
            <p class="gnb_desc">센터 다목적홀 공연과 갤러리 전시, 예매 마감 안내</p>
            <ul class="gnb_list">
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#shows">이달의 공연</a></li>
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#exhi">전시 안내</a></li>
              <li><a href="#" data-soon>지난 행사 기록</a></li>
            </ul>
          </div>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-class"><span class="gnb_no txt_num" aria-hidden="true">03</span>문화강좌</button>
          <div class="gnb_sub" id="gnb-class">
            <p class="gnb_desc">분야 · 요일 · 센터별 시민 강좌, 분기마다 모집</p>
            <ul class="gnb_list">
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#course">강좌 목록</a></li>
              <li><a href="#" data-soon>수강 신청</a></li>
            </ul>
          </div>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-rent"><span class="gnb_no txt_num" aria-hidden="true">04</span>공간대관</button>
          <div class="gnb_sub" id="gnb-rent">
            <p class="gnb_desc">연습실 · 다목적홀 · 공방을 층 도면에서 골라 대관</p>
            <ul class="gnb_list">
              <li><a href="#" data-soon>공간 둘러보기</a></li>
              <li><a href="#" data-soon>대관 신청</a></li>
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#rent">대관 현황</a></li>
            </ul>
          </div>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-news"><span class="gnb_no txt_num" aria-hidden="true">05</span>문화소식</button>
          <div class="gnb_sub" id="gnb-news">
            <p class="gnb_desc">공지와 서식, 인터뷰 · 기사, 수강생과 관객의 후기</p>
            <ul class="gnb_list">
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#news">공지사항</a></li>
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#mag">문화 매거진</a></li>
              <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#review">시민 후기</a></li>
              <li><a href="#" data-soon>자료실</a></li>
            </ul>
          </div>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-my"><span class="gnb_no txt_num" aria-hidden="true">06</span>마이페이지</button>
          <div class="gnb_sub" id="gnb-my">
            <p class="gnb_desc">예매 · 수강 · 대관 내역과 관심 행사</p>
            <ul class="gnb_list">
              <li><a href="#" data-soon>수강 내역</a></li>
              <li><a href="#" data-soon>대관 내역</a></li>
              <li><a href="#" data-soon>관심 행사</a></li>
              <li><a href="#" data-soon>정보 수정</a></li>
              <li><a href="#" data-soon>회원 탈퇴</a></li>
            </ul>
          </div>
        </li>
      </ul>
      <div class="nav_foot">
        <p class="nav_call">공연 · 대관 문의 <a class="txt_num" href="tel:042-610-7000">042-610-7000</a></p>
        <div class="nav_acct">
          <a class="btn btn_line btn_sm" href="#" data-soon>로그인</a>
          <a class="btn btn_pri btn_sm" href="#" data-soon>회원가입</a>
        </div>
      </div>
    </div>
  </nav>
</header>

<%-- 통합검색: 위에서 내려오는 와인색 판 --%>
<div class="modal" id="srch-modal" role="dialog" aria-modal="true" aria-labelledby="srch-tit">
  <div class="srch_box">
    <div class="inner">
      <div class="srch_top">
        <h2 class="srch_tit" id="srch-tit">공연 · 전시 · 강좌 · 공간 통합검색</h2>
        <button class="srch_x" type="button" data-modal-close aria-label="통합검색 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
      </div>
      <form class="srch_form" role="search" data-srch>
        <label class="blind" for="srch-q">검색어</label>
        <input class="srch_q" id="srch-q" type="search" placeholder="예) 인형극, 물레 도자, 은하강 연습실" autocomplete="off">
        <button class="srch_go" type="submit"><i class="bx bx-search" aria-hidden="true"></i>찾기</button>
      </form>
      <div class="srch_rank">
        <p class="srch_lbl">많이 찾는 말</p>
        <ol>
          <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#shows" data-modal-close><b class="txt_num">1</b>송년 음악회</a></li>
          <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#course" data-modal-close><b class="txt_num">2</b>물레 도자</a></li>
          <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#rent" data-modal-close><b class="txt_num">3</b>밴드 연습실</a></li>
          <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#exhi" data-modal-close><b class="txt_num">4</b>주민 사진전</a></li>
          <li><a href="${pageContext.request.contextPath}/jsp/sian_15/index.jsp#news" data-modal-close><b class="txt_num">5</b>대관 신청서</a></li>
        </ol>
      </div>
    </div>
  </div>
</div>
