<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 찾아가는 교육 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>찾아가는 교육 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/course/visit/visitForm.js" defer></script>
</head>
<body data-page="visit" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp">교육과정</a></li><li><span aria-current="page">찾아가는 교육</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>찾아가는 교육</h1>
          <p class="sub_desc">10명 이상 모이는 곳이면 경로당 · 학교 · 회사 어디든 강사가 찾아갑니다. 비용은 무료입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="교육과정 메뉴">
          <p class="snb_tit" aria-hidden="true">교육과정</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp">전체 과정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/visit/visitForm.jsp" aria-current="page">찾아가는 교육<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="blk" aria-labelledby="vp-tit">
          <h2 class="blk_tit" id="vp-tit">이런 곳에 갑니다</h2>
          <ul class="vpg" data-vpg></ul>
        </section>
        <section class="blk" aria-labelledby="vf-tit">
          <h2 class="blk_tit" id="vf-tit">진행 순서</h2>
          <ol class="flow"><li><b class="txt_num">1</b><h3>신청서 내기</h3><p>아래 신청서를 내면 담당자가 2일(근무일) 안에 전화드려요.</p></li><li><b class="txt_num">2</b><h3>일정 · 내용 맞추기</h3><p>인원 · 장소 · 기기 상황을 듣고 프로그램을 조정합니다.</p></li><li><b class="txt_num">3</b><h3>강사 · 장비 출발</h3><p>강사 2명과 노트북 · 와이파이 공유기를 가져갑니다.</p></li><li><b class="txt_num">4</b><h3>결과 안내</h3><p>교육 뒤 사진 · 만족도 결과를 보내 드려요.</p></li></ol>
        </section>
        <section class="blk" aria-labelledby="vform-tit">
          <h2 class="blk_tit" id="vform-tit">단체 신청서</h2>
          <div class="card_frm" data-step-root>
            <div data-step="1">
              <form class="frm" id="v-form" novalidate>
                <div class="frm_two">
                  <div class="frm_row"><label class="frm_lbl" for="v-org">기관 · 단체 이름<span class="req" aria-hidden="true">*</span></label><input class="input" id="v-org" required data-name="기관 · 단체 이름" autocomplete="organization"><p class="frm_err" aria-live="polite"></p></div>
                  <div class="frm_row"><label class="frm_lbl" for="v-name">담당자<span class="req" aria-hidden="true">*</span></label><input class="input" id="v-name" required data-name="담당자 이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
                </div>
                <div class="frm_two">
                  <div class="frm_row"><label class="frm_lbl" for="v-phone">연락처<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="v-phone" type="tel" required data-name="연락처" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
                  <div class="frm_row"><label class="frm_lbl" for="v-mail">이메일</label><input class="input" id="v-mail" type="email" data-check="email" autocomplete="email"><p class="frm_err" aria-live="polite"></p></div>
                </div>
                <fieldset class="frm_row"><legend class="frm_lbl">프로그램<span class="req" aria-hidden="true">*</span></legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="v-prog" value="senior" required data-name="프로그램" ><span class="chk_box"></span><span>경로당 · 복지관</span></label><label class="chk chk_radio"><input type="radio" name="v-prog" value="school" ><span class="chk_box"></span><span>초 · 중학교</span></label><label class="chk chk_radio"><input type="radio" name="v-prog" value="office" ><span class="chk_box"></span><span>기업 · 기관</span></label></div><p class="frm_err" aria-live="polite"></p></fieldset>
                <div class="frm_two">
                  <div class="frm_row"><label class="frm_lbl" for="v-num">예상 인원<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="v-num" type="number" min="10" max="40" required data-name="예상 인원" inputmode="numeric"><p class="frm_help" id="v-num-h">10–40명</p><p class="frm_err" aria-live="polite"></p></div>
                  <div class="frm_row"><label class="frm_lbl" for="v-date">희망 날짜<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="v-date" type="date" required data-name="희망 날짜"><p class="frm_help" id="v-date-h">신청일로부터 3주 뒤부터 가능해요.</p><p class="frm_err" aria-live="polite"></p></div>
                </div>
                <div class="frm_row"><label class="frm_lbl" for="v-addr">교육 장소 주소<span class="req" aria-hidden="true">*</span></label><input class="input" id="v-addr" required data-name="교육 장소 주소" autocomplete="street-address"><p class="frm_err" aria-live="polite"></p></div>
                <fieldset class="frm_row"><legend class="frm_lbl">현장 상황</legend><div class="opts"><label class="chk"><input type="checkbox" name="v-env" value="wifi" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>와이파이가 있어요</span></label><label class="chk"><input type="checkbox" name="v-env" value="screen" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>큰 화면 · 빔 프로젝터가 있어요</span></label><label class="chk"><input type="checkbox" name="v-env" value="pc" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>참가자 노트북 · 태블릿이 있어요</span></label></div></fieldset>
                <div class="frm_row"><label class="frm_lbl" for="v-memo">요청 사항</label><textarea class="input" id="v-memo" maxlength="500" aria-describedby="v-memo-h"></textarea><p class="frm_help" id="v-memo-h">참가자 연령 · 디지털 기기 경험 등을 적어 주시면 맞춰 준비합니다.</p><p class="frm_err" aria-live="polite"></p></div>
                <div class="frm_row"><label class="chk"><input type="checkbox" id="v-agree" required data-name="개인정보 수집 · 이용" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 담당자 이름 · 연락처를 일정 협의에만 쓰고 교육 뒤 1년 안에 파기하는 데 동의합니다.</span></label><p class="frm_err" aria-live="polite"></p></div>
              </form>
              <div class="frm_act"><button class="btn btn_pri" type="submit" form="v-form">신청서 내기</button></div>
            </div>
            <div class="done" data-step="2" hidden>
              <span class="apd_icon" aria-hidden="true"><svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22"/><path d="M14 24.5l7 7 13-14" fill="none" stroke-width="3.4" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
              <h3 class="done_tit" tabindex="-1">신청서를 받았어요</h3>
              <p class="done_desc" data-v-done></p>
              <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp">센터 과정 보기</a><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp">처음으로</a></div>
            </div>
          </div>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
