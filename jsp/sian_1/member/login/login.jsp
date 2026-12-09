<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 로그인 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>로그인 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/member/login/login.js" defer></script>
</head>
<body data-page="login" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp">회원</a></li><li><span aria-current="page">로그인</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>로그인</h1>
          <p class="sub_desc">로그인하면 시설 · 장비 예약과 예약 내역 확인을 할 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="회원 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp" aria-current="page">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/joinForm.jsp">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp">아이디 · 비밀번호 찾기</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="auth" aria-labelledby="lg-tit">
        <form class="auth_box" id="lg-form" novalidate>
          <h2 class="blind" id="lg-tit">아이디로 로그인</h2>
          <div class="fld">
            <label class="fld_lbl" for="lg-id">아이디</label>
            <input class="input" id="lg-id" required data-name="아이디" autocomplete="username" autocapitalize="off">
            <p class="frm_err" aria-live="polite"></p>
          </div>
          <div class="fld">
            <label class="fld_lbl" for="lg-pw">비밀번호</label>
            <div class="pw_wrap"><input class="input" id="lg-pw" type="password" required data-name="비밀번호" autocomplete="current-password"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div>
            <p class="frm_err" aria-live="polite"></p>
          </div>
          <div class="auth_opt">
            <label class="chk"><input type="checkbox" id="lg-save"><i aria-hidden="true"></i>아이디 저장</label>
            <span class="frm_help" data-caps hidden>Caps Lock이 켜져 있어요</span>
          </div>
          <button class="btn btn_pri" type="submit">로그인</button>
          <ul class="auth_lnk">
            <li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp">아이디 찾기</a></li>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp?tab=pw">비밀번호 찾기</a></li>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/joinForm.jsp">회원가입</a></li>
          </ul>
          <p class="auth_or">다른 방법으로 로그인</p>
          <div class="auth_alt">
            <button class="btn btn_line" type="button" data-soon><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="7" y="2.5" width="10" height="19" rx="2.5" fill="none" stroke="currentColor" stroke-width="1.7"/><path d="M10.5 18.5h3" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>휴대폰 본인인증으로 로그인</button>
            <button class="btn btn_line" type="button" data-soon><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2.5l7.5 3v6c0 4.6-3.2 8.4-7.5 10-4.3-1.6-7.5-5.4-7.5-10v-6z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><path d="M8.5 12l2.5 2.5 4.5-5" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>간편인증서로 로그인</button>
          </div>
        </form>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
