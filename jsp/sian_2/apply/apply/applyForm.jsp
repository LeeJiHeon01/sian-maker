<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 온라인 수강 신청 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>온라인 수강 신청 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/apply/apply/applyForm.js" defer></script>
</head>
<body data-page="apply" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/apply/applyForm.jsp">수강신청</a></li><li><span aria-current="page">온라인 신청</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>온라인 수강 신청</h1>
          <p class="sub_desc">과정을 고르고 신청서를 쓰면 끝. 회원가입 없이도 신청할 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="수강신청 메뉴">
          <p class="snb_tit" aria-hidden="true">수강신청</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/apply/applyForm.jsp" aria-current="page">온라인 신청<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/check/applyList.jsp">신청 확인 · 취소<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/guide/guide.jsp">수강 자격 · 선정 기준<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="apl" data-step-root>
          <ol class="stp" aria-label="신청 단계"><li aria-current="step">과정 고르기</li><li>신청서 쓰기</li><li>신청 완료</li></ol>
          <div class="apl_body">
            <div class="apl_main">
              <section data-step="1" aria-labelledby="ap1-tit">
                <h2 class="blk_tit" id="ap1-tit" tabindex="-1">어떤 과정을 들을까요?</h2>
                <ul class="pick" data-pick-list aria-label="신청할 수 있는 과정"></ul>
                <p class="frm_err" data-pick-err aria-live="polite"></p>
                <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">과정 자세히 보기</a><button class="btn btn_pri" type="button" data-next>다음 · 신청서 쓰기</button></div>
              </section>
              <section data-step="2" hidden aria-labelledby="ap2-tit">
                <h2 class="blk_tit" id="ap2-tit" tabindex="-1">신청서 쓰기</h2>
                <form class="frm" id="ap-form" novalidate>
                  <div class="frm_two">
                    <div class="frm_row"><label class="frm_lbl" for="ap-name">이름<span class="req" aria-hidden="true">*</span></label><input class="input" id="ap-name" required data-name="이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
                    <div class="frm_row"><label class="frm_lbl" for="ap-birth">생년월일<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="ap-birth" required data-name="생년월일" placeholder="1970-03-15" inputmode="numeric" aria-describedby="ap-birth-h"><p class="frm_help" id="ap-birth-h">어르신 · 청소년 과정은 나이를 확인해요.</p><p class="frm_err" aria-live="polite"></p></div>
                  </div>
                  <div class="frm_row"><label class="frm_lbl" for="ap-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="ap-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel" placeholder="010-1234-5678" aria-describedby="ap-phone-h"><p class="frm_help" id="ap-phone-h">선정 결과를 이 번호로 문자 보내 드려요.</p><p class="frm_err" aria-live="polite"></p></div>
                  <fieldset class="frm_row"><legend class="frm_lbl">거주 구분<span class="req" aria-hidden="true">*</span></legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="ap-res" value="거주" required data-name="거주 구분" ><span class="chk_box"></span><span>한결시 거주</span></label><label class="chk chk_radio"><input type="radio" name="ap-res" value="재직 · 재학" ><span class="chk_box"></span><span>한결시 재직 · 재학</span></label><label class="chk chk_radio"><input type="radio" name="ap-res" value="그 외" ><span class="chk_box"></span><span>그 외 (수강료 3만 원)</span></label></div><p class="frm_err" aria-live="polite"></p></fieldset>
                  <fieldset class="frm_row"><legend class="frm_lbl">필요한 도움</legend><div class="opts"><label class="chk"><input type="checkbox" name="ap-help" value="laptop" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>노트북을 빌리고 싶어요</span></label><label class="chk"><input type="checkbox" name="ap-help" value="big" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>큰 글자 교재가 필요해요</span></label><label class="chk"><input type="checkbox" name="ap-help" value="sign" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>수어 통역이 필요해요</span></label></div></fieldset>
                  <div class="frm_row"><label class="frm_lbl" for="ap-memo">강사에게 하고 싶은 말</label><textarea class="input" id="ap-memo" maxlength="300" placeholder="예) 스마트폰은 있지만 컴퓨터는 처음이에요."></textarea><p class="frm_help" id="ap-memo-h">선택 · 300자 이내</p><p class="frm_err" aria-live="polite"></p></div>
                  <div class="agree" data-agree-box><div class="agree_all"><label class="chk"><input type="checkbox" data-agree-all ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>모두 동의합니다 (선택 항목 포함)</span></label></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-priv" data-agree required data-name="개인정보 수집 · 이용" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 개인정보 수집 · 이용</span></label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="ag-priv-t">내용 보기</button></div><div class="agree_txt" id="ag-priv-t" inert><div>모으는 항목: 이름, 휴대전화, 생년월일, 거주 구분. 쓰는 곳: 수강생 선정 · 안내 문자, 출석 · 수료 관리. 보관 기간: 과정이 끝난 뒤 1년 (수료 기록은 수료증 재발급을 위해 5년). 동의하지 않을 수 있으며, 이 경우 신청이 되지 않습니다.</div></div><p class="frm_err" aria-live="polite"></p></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-sms" data-agree  ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em class="is_opt">[선택]</em> 교육 소식 문자 받기</span></label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="ag-sms-t">내용 보기</button></div><div class="agree_txt" id="ag-sms-t" inert><div>다음 학기 모집 · 행사 소식을 문자로 보내 드립니다. 언제든 끌 수 있어요.</div></div><p class="frm_err" aria-live="polite"></p></div></div>
                </form>
                <div class="frm_act"><button class="btn btn_line" type="button" data-prev>이전</button><button class="btn btn_pri" type="submit" form="ap-form">신청서 내기</button></div>
              </section>
              <section class="done" data-step="3" hidden aria-labelledby="ap3-tit">
                <span class="apd_icon" aria-hidden="true"><svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22"/><path d="M14 24.5l7 7 13-14" fill="none" stroke-width="3.4" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
                <h2 class="done_tit" id="ap3-tit" tabindex="-1" data-done-tit>신청이 접수됐어요</h2>
                <p class="done_desc" data-done-desc></p>
                <dl class="kv done_kv" data-done-kv></dl>
                <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/apply/check/applyList.jsp">신청 확인 · 취소</a><button class="btn btn_pri" type="button" data-again>다른 과정 신청</button></div>
              </section>
            </div>
            <section class="asum" aria-label="고른 과정" data-asum></section>
          </div>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
