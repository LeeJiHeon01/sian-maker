<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 로그인 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>로그인 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/member/login/login.js" defer></script>
</head>
<body data-page="login" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp">회원</a></li><li><span aria-current="page">로그인</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>로그인</h1>
          <p class="sub_desc">로그인하면 내 강의실에서 출석 · 자료 · 수료증을 볼 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="회원 메뉴">
          <p class="snb_tit" aria-hidden="true">회원</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp" aria-current="page">로그인<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/join/joinForm.jsp">회원가입<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp">아이디 · 비밀번호 찾기<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="auth" aria-labelledby="lg-tit">
          <form class="auth_box frm" id="lg-form" novalidate>
            <h2 class="auth_tit" id="lg-tit">다시 만나 반가워요</h2>
            <div class="frm_row"><label class="frm_lbl" for="lg-id">아이디<span class="req" aria-hidden="true">*</span></label><input class="input" id="lg-id" required data-name="아이디" autocomplete="username" autocapitalize="off"><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_row"><label class="frm_lbl" for="lg-pw">비밀번호<span class="req" aria-hidden="true">*</span></label><div class="pw_wrap"><input class="input" id="lg-pw" type="password" required data-name="비밀번호" autocomplete="current-password"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_err" aria-live="polite"></p></div>
            <div class="auth_opt"><label class="chk"><input type="checkbox" id="lg-save" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>아이디 저장</span></label><span class="frm_help" data-caps hidden>Caps Lock이 켜져 있어요</span></div>
            <button class="btn btn_pri auth_sbm" type="submit">로그인</button>
            <ul class="auth_lnk"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp">아이디 찾기</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp?tab=pw">비밀번호 찾기</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/join/joinForm.jsp">회원가입</a></li></ul>
          </form>
          <div class="auth_side">
            <h2 class="auth_stit">회원이 아니어도 괜찮아요</h2>
            <p>수강 신청과 신청 확인은 이름 · 휴대전화만으로 할 수 있어요.</p>
            <a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/apply/apply/applyForm.jsp">비회원으로 신청하기</a>
            <a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/apply/check/applyList.jsp">비회원 신청 확인</a>
          </div>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
