<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_9/include/head.jsp" %>
  <title>프로토랩 | 도면 한 장으로 시작하는 시제품</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_9/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_9/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_9/include/header.jsp" %>

  <main id="main">
    <%-- 1. 히어로 + 즉시 견적 계산기 --%>
    <section class="hero" id="quote" aria-labelledby="hero-title">
      <div class="hero_bg" aria-hidden="true"></div>
      <div class="inner hero_in">
        <div class="hero_copy">
          <p class="hero_eye txt_mono" data-reveal><span></span>INSTANT QUOTE · 24H</p>
          <h1 class="hero_tit" id="hero-title" data-reveal data-reveal-delay="1">도면 한 장이면<br>내일 <em>시제품</em>이<br>나와요</h1>
          <p class="hero_desc" data-reveal data-reveal-delay="2">3D 프린팅 · 레이저 · CNC 가공까지. 크기와 수량만 고르면 금액과 출고일이 바로 계산됩니다.</p>
          <dl class="hero_stat" data-reveal data-reveal-delay="3">
            <div><dt>누적 제작</dt><dd class="txt_mono"><span data-count="18400">0</span>건</dd></div>
            <div><dt>평균 납기</dt><dd class="txt_mono">2.3일</dd></div>
            <div><dt>재주문율</dt><dd class="txt_mono"><span data-count="74">0</span>%</dd></div>
          </dl>
        </div>

        <div class="calc" data-reveal data-reveal-delay="2">
          <div class="calc_head">
            <h2 class="calc_tit">즉시 견적 계산기</h2>
            <p class="calc_hint txt_mono">단위 · 원(VAT 별도)</p>
          </div>
          <form class="calc_form" id="calc" novalidate>
            <fieldset class="calc_proc">
              <legend class="calc_lbl">공정</legend>
              <div class="proc_seg" data-proc-seg></div>
            </fieldset>
            <div class="calc_row">
              <div class="calc_fld">
                <label class="calc_lbl" for="calc-mat">소재</label>
                <select class="input" id="calc-mat" data-mat></select>
              </div>
              <div class="calc_fld">
                <span class="calc_lbl" id="qty-label">수량</span>
                <div class="step" role="group" aria-labelledby="qty-label">
                  <button type="button" data-qty="-1" aria-label="수량 줄이기">−</button>
                  <input class="txt_mono" type="number" inputmode="numeric" min="1" max="500" value="5" data-qty-input aria-labelledby="qty-label">
                  <button type="button" data-qty="1" aria-label="수량 늘리기">+</button>
                </div>
              </div>
            </div>
            <div class="calc_fld">
              <label class="calc_lbl" for="calc-size">가장 긴 변 <b class="txt_mono" data-size-out>12 cm</b></label>
              <input class="rng" id="calc-size" type="range" min="2" max="40" step="1" value="12" data-size>
              <div class="rng_ticks txt_mono" aria-hidden="true"><span>2</span><span>10</span><span>20</span><span>30</span><span>40cm</span></div>
            </div>
            <label class="sw">
              <input type="checkbox" data-rush>
              <span class="sw_ui" aria-hidden="true"></span>
              <span>급행 제작 <small>(+30%, 출고 하루 단축)</small></span>
            </label>
            <div class="calc_out" aria-live="polite">
              <div class="calc_view" aria-hidden="true">
                <svg viewBox="0 0 120 120"><g class="cube" data-cube><path d="M60 18l34 20v40L60 98 26 78V38z" fill="#fff1e8" stroke="#ff6a13" stroke-width="2"/><path d="M26 38l34 20 34-20M60 58v40" fill="none" stroke="#ff6a13" stroke-width="2"/></g></svg>
              </div>
              <div>
                <p class="calc_amt"><b class="txt_mono" data-total>0</b><span>원</span></p>
                <p class="calc_meta">개당 <b class="txt_mono" data-unit>0</b>원 · <b data-ship>출고일</b> 출고 예정</p>
              </div>
            </div>
            <div class="calc_act">
              <button class="btn_sq btn_sq_ln" type="button" data-add-calc>견적함 담기</button>
              <button class="btn_sq btn_sq_or" type="button" data-open-quote>정식 견적 요청 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </form>
        </div>
      </div>
    </section>

    <%-- 2. 공정 비교 --%>
    <section class="sec process" id="process" aria-labelledby="process-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <p class="sec_eye txt_mono">02 / PROCESS</p>
          <h2 class="sec_tit" id="process-title">어떤 공정이 맞을까요?</h2>
          <p class="sec_desc">막대가 길수록 좋아요. 단가는 길수록 저렴해요.</p>
        </div>
        <ul class="procs" data-procs></ul>
      </div>
    </section>

    <%-- 3. 제작 사례 --%>
    <section class="sec cases" id="cases" aria-labelledby="cases-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_eye txt_mono">03 / CASES</p>
            <h2 class="sec_tit" id="cases-title">이런 걸 만들었어요</h2>
          </div>
          <div class="tags" role="group" aria-label="사례 분류" data-case-filter></div>
        </div>
        <ul class="case_grid" data-cases aria-live="polite" aria-busy="true"></ul>
      </div>
    </section>

    <%-- 4. 진행 방식 (스크롤하면 왼쪽 진행선이 채워짐) --%>
    <section class="sec flow" id="flow" aria-labelledby="flow-title">
      <div class="inner flow_in">
        <div class="flow_side">
          <p class="sec_eye txt_mono">04 / FLOW</p>
          <h2 class="sec_tit" id="flow-title">업로드부터<br>받기까지</h2>
          <p class="sec_desc">평균 2.3일. 진행 상황은 단계마다 문자로 알려 드려요.</p>
        </div>
        <div class="flow_trk">
          <span class="flow_line" aria-hidden="true"><span data-flow-fill></span></span>
          <ol class="flow_list" data-flow></ol>
        </div>
      </div>
    </section>

    <%-- 5. 장비 스토어 (비교 담기 → 아래 비교 서랍) --%>
    <section class="sec store" id="store" aria-labelledby="store-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_eye txt_mono">05 / STORE</p>
            <h2 class="sec_tit" id="store-title">직접 뽑고 싶다면</h2>
            <p class="sec_desc">저희가 매일 쓰는 장비를 그대로 팝니다. 두 대 이상 고르면 나란히 비교해 드려요.</p>
          </div>
          <a class="link_more" href="#" data-soon>스토어 전체 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <ul class="shop_grid" data-store></ul>
      </div>
    </section>

    <%-- 6. 도면 올리기 (끌어다 놓기) --%>
    <section class="upl" id="upload" aria-labelledby="upload-title">
      <div class="inner">
        <div class="upl_box" data-drop data-reveal>
          <svg class="upl_ic" viewBox="0 0 48 48" aria-hidden="true"><path d="M24 32V10M15 19l9-9 9 9" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/><path d="M8 30v8h32v-8" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg>
          <h2 class="upl_tit" id="upload-title">도면 파일을 여기에 끌어다 놓으세요</h2>
          <p class="upl_desc">STL · STEP · OBJ · DXF · PDF, 최대 50MB · 파일만 있으면 엔지니어가 2시간 안에 연락드려요.</p>
          <label class="btn_sq btn_sq_or upl_btn" for="upload-file">파일 선택</label>
          <input class="blind" id="upload-file" type="file" accept=".stl,.step,.stp,.obj,.dxf,.pdf" data-upload>
          <p class="upl_file txt_mono" data-upload-name aria-live="polite"></p>
        </div>
      </div>
    </section>
  </main>

  <%-- 비교 서랍 --%>
  <div class="cmp" data-compare aria-live="polite" hidden>
    <div class="inner cmp_in">
      <div class="cmp_tbl" data-compare-table></div>
      <button class="icon_btn cmp_close" type="button" data-compare-clear aria-label="비교 모두 해제"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></button>
    </div>
  </div>

  <%-- 정식 견적 요청 창 --%>
  <div class="modal" id="quote-modal" role="dialog" aria-modal="true" aria-labelledby="quote-title">
    <div class="mdl_card qt">
      <div class="qt_head">
        <h2 id="quote-title">정식 견적 요청</h2>
        <button class="icon_btn" type="button" data-modal-close aria-label="닫기"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></button>
      </div>
      <form class="qt_form" id="quote-form" novalidate>
        <div class="qt_sum" data-quote-summary></div>
        <div class="qt_row">
          <div class="fld" data-field="name">
            <label class="fld_lbl" for="q-name">이름 · 회사 <b aria-hidden="true">*</b></label>
            <input class="input" id="q-name" name="name" autocomplete="name" aria-describedby="q-name-err">
            <p class="fld_err" id="q-name-err" hidden></p>
          </div>
          <div class="fld" data-field="phone">
            <label class="fld_lbl" for="q-phone">연락처 <b aria-hidden="true">*</b></label>
            <input class="input" id="q-phone" name="phone" type="tel" inputmode="numeric" placeholder="010-0000-0000" autocomplete="tel" aria-describedby="q-phone-err">
            <p class="fld_err" id="q-phone-err" hidden></p>
          </div>
        </div>
        <div class="fld" data-field="email">
          <label class="fld_lbl" for="q-email">이메일 (견적서 받을 곳) <b aria-hidden="true">*</b></label>
          <input class="input" id="q-email" name="email" type="email" autocomplete="email" aria-describedby="q-email-err">
          <p class="fld_err" id="q-email-err" hidden></p>
        </div>
        <div class="fld">
          <label class="fld_lbl" for="q-memo">요청 사항 (선택)</label>
          <textarea class="input qt_memo" id="q-memo" name="memo" rows="3" placeholder="후가공 · 색상 · 공차 등"></textarea>
        </div>
        <button class="btn_sq btn_sq_or qt_sbm" type="submit">견적서 받기</button>
      </form>
      <div class="qt_done" hidden>
        <svg viewBox="0 0 64 64" aria-hidden="true"><rect x="4" y="4" width="56" height="56" rx="16" fill="#ff6a13"/><path d="M20 33l8 8 16-18" fill="none" stroke="#fff" stroke-width="4.5" stroke-linecap="round" stroke-linejoin="round"/></svg>
        <h3>견적 요청이 접수되었어요</h3>
        <p class="txt_mono" data-quote-no></p>
        <p data-quote-mail></p>
        <button class="btn_sq btn_sq_ln" type="button" data-modal-close>확인</button>
      </div>
    </div>
  </div>

  <%@ include file="/jsp/sian_9/include/footer.jsp" %>

</body>
</html>
