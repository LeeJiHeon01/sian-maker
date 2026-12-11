<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 아이디 · 비밀번호 찾기 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>아이디 · 비밀번호 찾기 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/member/find/find.js" defer></script>
</head>
<body data-page="find" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/login/login.jsp">회원</a></li><li><span aria-current="page">아이디 · 비밀번호 찾기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>아이디 · 비밀번호 찾기</h1>
          <p class="sub_desc">가입할 때 적은 이름과 휴대폰 번호로 찾을 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="회원 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/login/login.jsp">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/join/joinForm.jsp">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/find/find.jsp" aria-current="page">아이디 · 비밀번호 찾기</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="auth" aria-labelledby="fd-tit">
        <h2 class="blind" id="fd-tit">찾을 항목</h2>
        <div class="tabs mb_24" role="tablist" aria-label="찾을 항목">
          <button class="tabs_btn" type="button" role="tab" id="tab-id" aria-selected="true" aria-controls="panel-id">아이디 찾기</button>
          <button class="tabs_btn" type="button" role="tab" id="tab-pw" aria-selected="false" aria-controls="panel-pw" tabindex="-1">비밀번호 찾기</button>
        </div>
        <div id="panel-id" role="tabpanel" aria-labelledby="tab-id">
          <form class="auth_box" data-find="id" novalidate>
            <p class="frm_help">가입할 때 적은 이름과 휴대폰 번호로 아이디를 찾습니다.</p>
            
            <div class="fld">
              <label class="fld_lbl" for="id-name">이름</label>
              <input class="input" id="id-name" required data-name="이름" autocomplete="name">
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="fld">
              <label class="fld_lbl" for="id-phone">휴대폰</label>
              <input class="input" id="id-phone" type="tel" required data-name="휴대폰 번호" data-check="phone" autocomplete="tel" placeholder="010-0000-0000">
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <button class="btn btn_pri" type="submit">아이디 찾기</button>
            <div class="note" data-find-res hidden aria-live="polite"></div>
          </form>
        </div>
        <div id="panel-pw" role="tabpanel" aria-labelledby="tab-pw" hidden>
          <form class="auth_box" data-find="pw" novalidate>
            <p class="frm_help">가입할 때 적은 이름과 휴대폰 번호로 임시 비밀번호를 문자로 보내 드립니다.</p>
            <div class="fld">
              <label class="fld_lbl" for="pw-id">아이디</label>
              <input class="input" id="pw-id" required data-name="아이디" autocapitalize="off" autocomplete="username">
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="fld">
              <label class="fld_lbl" for="pw-name">이름</label>
              <input class="input" id="pw-name" required data-name="이름" autocomplete="name">
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="fld">
              <label class="fld_lbl" for="pw-phone">휴대폰</label>
              <input class="input" id="pw-phone" type="tel" required data-name="휴대폰 번호" data-check="phone" autocomplete="tel" placeholder="010-0000-0000">
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <button class="btn btn_pri" type="submit">임시 비밀번호 받기</button>
            <div class="note" data-find-res hidden aria-live="polite"></div>
          </form>
        </div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
