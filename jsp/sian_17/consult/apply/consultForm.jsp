<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-08 상담문의: 한 폼에서 구분만 바꾼다 — 상권 진단 신청(기본) · 양수 희망 · 양도 희망(내 가게 내놓기)
     ?type=diag|buy|sell 로 구분을 고른 채 열림, ?no=A9 면 관심 매물번호 자동. 필수는 연락처 · 동의뿐 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>상담문의 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/consult/apply/consultForm.js" defer></script>
</head>
<body data-page="consult" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">상담문의</li>
          </ol>
        </nav>
        <h1 class="sub_tit">상담문의</h1>
      </div>
    </div>

    <div class="inner sub_con form_page">
      <ol class="flow_list" aria-label="진행 단계">
        <li aria-current="step"><b>상담 신청</b><span>지금 이 화면</span></li>
        <li><b>담당자 배정</b><span>문의 구분에 따라 배정</span></li>
        <li><b>연락</b><span>통화 편한 시간에 전화</span></li>
      </ol>
      <p class="form_req"><span class="marking"></span> 필수 항목만 입력하면 접수됩니다.</p>

      <form class="cs_form" id="cs_form" novalidate>
        <section class="form_sec" aria-labelledby="fs_type">
          <h2 class="form_sec_tit" id="fs_type">상담 구분 <span class="marking"></span></h2>
          <div class="type_cards">
            <span class="designRadio card"><input type="radio" id="ct_diag" name="ctype" value="diag" checked><label for="ct_diag"><i class="bx bx-pulse" aria-hidden="true"></i><b>상권 진단 신청</b></label></span>
            <span class="designRadio card"><input type="radio" id="ct_buy" name="ctype" value="buy"><label for="ct_buy"><i class="bx bx-store" aria-hidden="true"></i><b>양수 희망</b><small>이런 가게를 인수하고 싶어요</small></label></span>
            <span class="designRadio card"><input type="radio" id="ct_sell" name="ctype" value="sell"><label for="ct_sell"><i class="bx bx-key" aria-hidden="true"></i><b>양도 희망</b><small>내 가게 내놓기</small></label></span>
          </div>
        </section>

        <%-- 3 상권 진단 내용 --%>
        <section class="form_sec" aria-labelledby="fs_diag" data-for="diag">
          <h2 class="form_sec_tit" id="fs_diag">상권 진단 내용</h2>
          <div class="form_row">
            <div class="form_group wide">
              <label class="form_label" for="cs_msg">문의 내용</label>
              <textarea id="cs_msg" name="msg" rows="5" maxlength="500" placeholder="예: 범어동 카페 자리 매출이 궁금합니다." data-count="cs_msg_cnt"></textarea>
              <p class="form_exp tar" id="cs_msg_cnt" aria-live="polite">0 / 500</p>
            </div>
            <div class="form_group solo">
              <label class="form_label" for="cs_no">관심 매물번호</label>
              <input id="cs_no" name="no" type="text" maxlength="10" placeholder="예: A9">
              <p class="form_exp">매물 상세에서 "이 매물, 전문가에게 진단받기"로 들어오면 자동으로 채워집니다.</p>
            </div>
          </div>
        </section>

        <%-- 4 양수 희망 조건 --%>
        <section class="form_sec" aria-labelledby="fs_buy" data-for="buy" hidden>
          <h2 class="form_sec_tit" id="fs_buy">희망 조건</h2>
          <div class="form_row">
            <div class="form_group">
              <p class="form_label" id="bw_lbl">희망 지역</p>
              <div class="loc_sel" role="group" aria-labelledby="bw_lbl">
                <label class="sr_only" for="bw_sido">시 · 도</label>
                <select id="bw_sido"><option value="">시 · 도</option><option>대구광역시</option><option>경상북도</option></select>
                <label class="sr_only" for="bw_gu">시 · 군 · 구</label>
                <select id="bw_gu" disabled><option value="">시 · 군 · 구</option></select>
              </div>
            </div>
            <div class="form_group"><label class="form_label" for="bw_cost">창업비용 상한 (만원)</label><div class="form_group_in"><input id="bw_cost" type="number" min="0" placeholder="20000" data-won="won_bw_cost"><span class="input_unit">만원</span></div><p class="form_exp amt" id="won_bw_cost"></p></div>
            <div class="form_group"><label class="form_label" for="bw_rent">월세 상한 (만원)</label><div class="form_group_in"><input id="bw_rent" type="number" min="0" placeholder="300"><span class="input_unit">만원</span></div></div>
            <div class="form_group"><label class="form_label" for="bw_profit">희망 월수익 (만원)</label><div class="form_group_in"><input id="bw_profit" type="number" min="0" placeholder="500"><span class="input_unit">만원</span></div><p class="form_exp">0 이상 정수. 접수 후 담당자가 조건에 맞는 매물을 제안합니다.</p></div>
          </div>
          <fieldset class="form_group mt20">
            <legend class="form_label">업종</legend>
            <div class="opt_list" data-buy-cates></div>
          </fieldset>
          <span class="designChk plain mt20"><input type="checkbox" id="bw_alarm"><label for="bw_alarm">조건에 맞는 매물이 나오면 문자로 알림 받기 (선택)</label></span>
        </section>

        <%-- 5 양도 희망 — 가게 정보 --%>
        <section class="form_sec" aria-labelledby="fs_sell" data-for="sell" hidden>
          <h2 class="form_sec_tit" id="fs_sell">가게 정보 <small>대략적인 정보만 있어도 됩니다. 정확한 금액은 몰라도 괜찮아요.</small></h2>
          <div class="form_row">
            <div class="form_group solo">
              <label class="form_label" for="sl_brand">업종 · 브랜드 (선택)</label>
              <input id="sl_brand" type="text" maxlength="30" placeholder="예: 카페 · 달빛커피">
              <p class="form_exp">30자 이내. 프랜차이즈가 아니면 업종만 적어도 됩니다.</p>
            </div>
          </div>
          <div class="loc_split mt20">
            <div class="loc_left">
              <div class="form_group">
                <p class="form_label" id="sl_lbl">가게 주소</p>
                <div class="loc_sel" role="group" aria-labelledby="sl_lbl">
                  <label class="sr_only" for="sl_sido">시 · 도</label>
                  <select id="sl_sido"><option value="">시 · 도</option><option>대구광역시</option><option>경상북도</option></select>
                  <label class="sr_only" for="sl_gu">시 · 군 · 구</label>
                  <select id="sl_gu" disabled><option value="">시 · 군 · 구</option></select>
                  <label class="sr_only" for="sl_dong">읍 · 면 · 동</label>
                  <select id="sl_dong" disabled><option value="">읍 · 면 · 동</option></select>
                </div>
                <p class="form_exp">지도에서 가게 자리를 누르면 시 · 구 · 동이 자동으로 골라집니다. 직접 골라도 됩니다.</p>
              </div>
            </div>
            <div class="loc_right">
              <div class="map_box form_map" data-map>
                <div class="map_view">
                  <div class="map_layer">
                    <img src="${pageContext.request.contextPath}/img/sian_17/map-city.svg" alt="" width="1200" height="800">
                    <div data-pins></div>
                  </div>
                </div>
                <div class="map_ctrl">
                  <button type="button" data-zoom="in" aria-label="지도 확대"><i class="bx bx-plus" aria-hidden="true"></i></button>
                  <button type="button" data-zoom="out" aria-label="지도 축소"><i class="bx bx-minus" aria-hidden="true"></i></button>
                  <span data-zoom-val aria-live="polite">100%</span>
                  <button type="button" data-zoom="reset" aria-label="처음 위치로"><i class="bx bx-current-location" aria-hidden="true"></i></button>
                </div>
              </div>
              <p class="form_exp">지도는 마우스 휠 · 두 손가락으로 확대 · 축소, 끌어서 이동합니다. 오른쪽 위 [처음 위치]로 되돌립니다.</p>
            </div>
          </div>
          <div class="form_row mt20">
            <div class="form_group"><label class="form_label" for="sl_dep">보증금 (만원)</label><div class="form_group_in"><input id="sl_dep" type="number" min="0" data-won="won_sl_dep"><span class="input_unit">만원</span></div><p class="form_exp amt" id="won_sl_dep"></p></div>
            <div class="form_group"><label class="form_label" for="sl_rent">월세 (만원)</label><div class="form_group_in"><input id="sl_rent" type="number" min="0" data-won="won_sl_rent"><span class="input_unit">만원</span></div><p class="form_exp amt" id="won_sl_rent"></p></div>
            <div class="form_group"><label class="form_label" for="sl_mng">관리비 (만원)</label><div class="form_group_in"><input id="sl_mng" type="number" min="0" data-won="won_sl_mng"><span class="input_unit">만원</span></div><p class="form_exp amt" id="won_sl_mng"></p></div>
            <div class="form_group">
              <p class="form_label" id="sl_fl_lbl">층수</p>
              <div class="form_group_in" role="group" aria-labelledby="sl_fl_lbl">
                <label class="sr_only" for="sl_under">지상 · 지하</label>
                <select id="sl_under" class="input100"><option>지상</option><option>지하</option></select>
                <label class="sr_only" for="sl_fl">해당 층</label><input id="sl_fl" type="number" min="1"><span class="input_unit">층 /</span>
                <label class="sr_only" for="sl_flt">전체 층</label><input id="sl_flt" type="number" min="1"><span class="input_unit">층</span>
              </div>
            </div>
            <div class="form_group"><label class="form_label" for="sl_py">면적 (평)</label><div class="form_group_in"><input id="sl_py" type="number" min="0" step="0.1" data-m2="m2_sl"><span class="input_unit">평</span></div><p class="form_exp amt" id="m2_sl"></p><p class="form_exp">평으로 넣으면 ㎡가 자동으로 계산됩니다 (1평 = 3.3058㎡) .</p></div>
            <div class="form_group"><label class="form_label" for="sl_sales">월매출 (대략)</label><div class="form_group_in"><input id="sl_sales" type="number" min="0" data-won="won_sl_sales"><span class="input_unit">만원</span></div><p class="form_exp amt" id="won_sl_sales"></p></div>
            <div class="form_group">
              <label class="form_label" for="sl_prem">희망 권리금 (대략)</label>
              <div class="form_group_in"><input id="sl_prem" type="number" min="0" data-won="won_sl_prem"><span class="input_unit">만원</span></div>
              <p class="form_exp amt" id="won_sl_prem"></p>
              <span class="designChk plain mt10"><input type="checkbox" id="sl_talk"><label for="sl_talk">협의 — 금액은 상담 때 정할게요</label></span>
            </div>
          </div>
          <p class="form_exp mt10">통화 편한 시간은 아래 연락 정보 칸에 적어 주세요.</p>
          <p class="rule_box"><i class="bx bx-info-circle" aria-hidden="true"></i>접수 후 담당자가 연락드려 내용을 확인하고, 정식 매물로 등록 해 드립니다.</p>
        </section>

        <%-- 6 연락 정보 --%>
        <section class="form_sec" aria-labelledby="fs_who">
          <h2 class="form_sec_tit" id="fs_who">연락 정보</h2>
          <div class="form_row">
            <div class="form_group">
              <label class="form_label" for="cs_tel">연락처 <span class="marking"></span></label>
              <input id="cs_tel" name="tel" type="tel" required data-check="phone" placeholder="010-0000-0000" autocomplete="tel">
              <p class="form_exp">휴대폰 · 일반전화 모두 가능</p>
            </div>
            <div class="form_group"><label class="form_label" for="cs_name">이름</label><input id="cs_name" type="text" maxlength="20" autocomplete="name"></div>
            <div class="form_group"><label class="form_label" for="cs_time">통화 편한 시간</label><input id="cs_time" type="text" maxlength="30" placeholder="예: 평일 오후 2~5시"></div>
          </div>
        </section>

        <div class="agree_box">
          <span class="designChk plain"><input type="checkbox" id="cs_agree" required data-label="개인정보 수집 · 이용"><label for="cs_agree">개인정보 수집 · 이용에 동의합니다 <span class="marking"></span></label></span>
          <button class="btn btn-line-dark sm" type="button" aria-expanded="false" aria-controls="cs_policy" data-policy>내용 보기</button>
          <div class="policy" id="cs_policy" hidden>
            <p>수집 항목: 연락처, 이름, 통화 편한 시간, 상담 내용 / 목적: 상담 연락 · 매물 제안 / 보유 기간: 상담 종료 후 1년. 동의를 거부할 수 있으나, 거부하면 상담 신청을 할 수 없습니다. 동의 일시가 기록됩니다.</p>
          </div>
        </div>
        <div class="btn_submit"><button class="btn btn-primary lg" type="submit">상담 신청</button></div>
      </form>

      <div class="done_box" data-done hidden tabindex="-1">
        <i class="bx bx-check-circle" aria-hidden="true"></i>
        <h2 class="done_tit">접수되었습니다</h2>
        <p class="done_txt">담당자가 남기신 통화 편한 시간에 연락드립니다. 처리 상태는 남기신 연락처로 문자 안내해 드립니다.</p>
        <p class="done_txt" data-done-sell hidden>사진과 가격까지 지금 바로 올리시려면 정식 매물로 등록해 주세요.</p>
        <div class="btn_wrap">
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_17/item/register/registerForm.jsp" data-done-sell hidden>정식 매물 등록하기</a>
          <a class="btn btn-line-dark" href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp">메인으로</a>
        </div>
      </div>

      <section class="direct_box" aria-labelledby="direct_t">
        <h2 class="direct_tit" id="direct_t">바로 연결</h2>
        <a class="direct_item" href="tel:053-269-5699"><i class="bx bx-phone-call" aria-hidden="true"></i><span>전화</span><b class="txt_num">053-269-5699</b></a>
        <p class="direct_item"><i class="bx bx-message-dots" aria-hidden="true"></i><span>문자 상담 번호</span><em class="wait_txt">회신 대기</em></p>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
