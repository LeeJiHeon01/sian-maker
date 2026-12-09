<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-07 매물 등록하기 (로그인 없이 바로 등록, 1단 폼)
     신청자 → 매물 종류 → 가격 · 면적 → 추가 정보(필수 표시 항목) → 위치 · 건물 정보 → 사진 → 동의 → 접수 완료(접수번호)
     data-show 로 매물 유형 · 매물 구분 · 거래종류에 따라 칸을 보이고 숨긴다 (js/sian_13/item/register/registerForm.js) --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>매물 등록하기 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/item/register/registerForm.js" defer></script>
</head>
<body data-page="register" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">매물 등록하기</li>
          </ol>
        </nav>
        <h1 class="sub_tit">매물 등록하기</h1>
      </div>
    </div>

    <div class="inner sub_con form_page">
      <div class="form_intro">
        <p><i class="bx bx-info-circle" aria-hidden="true"></i>등록한 매물은 담당자 확인 · 승인 후 공개 됩니다. 이후 진행 상황은 문자 또는 전화로 안내드립니다.</p>
        <p class="form_req"><span class="marking"></span> 필수 항목 6개만 입력하면 등록됩니다.</p>
      </div>

      <form class="reg_form" id="reg_form" novalidate>
        <%-- 3 신청자 정보 --%>
        <section class="form_sec" aria-labelledby="fs_who">
          <h2 class="form_sec_tit" id="fs_who">신청자 정보</h2>
          <div class="form_row">
            <div class="form_group">
              <label class="form_label" for="rg_name">성함 <span class="marking"></span></label>
              <input id="rg_name" name="name" type="text" maxlength="20" required data-check="name" placeholder="2~20자" autocomplete="name">
            </div>
            <div class="form_group">
              <label class="form_label" for="rg_tel">연락처 <span class="marking"></span></label>
              <input id="rg_tel" name="tel" type="tel" required data-check="phone" placeholder="010-0000-0000" autocomplete="tel">
            </div>
          </div>
        </section>

        <%-- 4 매물 종류 --%>
        <section class="form_sec" aria-labelledby="fs_kind">
          <h2 class="form_sec_tit" id="fs_kind">매물 종류</h2>
          <fieldset class="form_group">
            <legend class="form_label">매물 유형 <span class="marking"></span></legend>
            <div class="opt_list" data-types></div>
          </fieldset>
          <div class="form_sub" data-show="fr">
            <fieldset class="form_group">
              <legend class="form_label">매물 구분 <span class="marking"></span></legend>
              <div class="opt_list">
                <span class="designRadio"><input type="radio" id="dv_tr" name="div" value="transfer" checked><label for="dv_tr">양도 매물</label></span>
                <span class="designRadio"><input type="radio" id="dv_new" name="div" value="new"><label for="dv_new">신규 창업</label></span>
              </div>
              <p class="form_exp">신규 창업은 빈 자리를 새로 빌려 여는 매물 — 거래종류가 월세(임대) 로 바뀌고, 기존 매출 · 순수익 칸은 받지 않습니다.</p>
            </fieldset>
            <fieldset class="form_group mt20">
              <legend class="form_label">업종 <span class="marking"></span></legend>
              <div class="opt_list" data-cates></div>
            </fieldset>
            <div class="form_row mt20">
              <div class="form_group solo">
                <label class="form_label" for="rg_brand">브랜드 <span class="marking"></span></label>
                <select id="rg_brand" name="brand" data-label="브랜드" data-req-when="fr"></select>
                <p class="form_exp">브랜드 목록에서 선택</p>
              </div>
            </div>
          </div>
        </section>

        <%-- 5 가격 · 면적 --%>
        <section class="form_sec" aria-labelledby="fs_price">
          <h2 class="form_sec_tit" id="fs_price">가격 · 면적 <small>공개 후 가격을 바꾸면 다시 승인을 거칩니다.</small></h2>
          <fieldset class="form_group" data-show="re">
            <legend class="form_label">거래종류 <span class="marking"></span></legend>
            <div class="opt_list">
              <span class="designRadio"><input type="radio" id="tr_sale" name="trade" value="매매"><label for="tr_sale">매매</label></span>
              <span class="designRadio"><input type="radio" id="tr_jeon" name="trade" value="전세"><label for="tr_jeon">전세</label></span>
              <span class="designRadio"><input type="radio" id="tr_month" name="trade" value="월세" checked><label for="tr_month">월세</label></span>
              <span class="designRadio"><input type="radio" id="tr_short" name="trade" value="단기임대"><label for="tr_short">단기임대</label></span>
            </div>
          </fieldset>
          <div class="trade_auto" data-show="fr">
            <p class="form_label">거래종류</p>
            <p class="trade_val"><b data-trade-auto>양도</b> — 위 「매물 구분」에 따라 정해집니다 (양도 매물 = 양도 · 신규 창업 = 월세). 매매 · 전세 · 단기임대는 부동산 매물만 고를 수 있습니다.</p>
          </div>
          <p class="form_exp mt10" data-show="transfer">양도: 보증금 · 월세는 건물주와 맺은 지금 임대 계약 (기존 보증금 · 기존 월세), 권리금 및 시설비용은 점주에게 주는 돈</p>

          <div class="form_row mt20" data-show="sale">
            <div class="form_group">
              <label class="form_label" for="rg_sale">매매가 (만원)</label>
              <div class="form_group_in"><input id="rg_sale" name="sale" type="number" min="0" data-won="won_sale"><span class="input_unit">만원</span></div>
              <p class="form_exp amt" id="won_sale" aria-live="polite"></p>
            </div>
            <fieldset class="form_group">
              <legend class="form_label">융자금</legend>
              <div class="opt_list">
                <span class="designRadio"><input type="radio" id="ln_hide" name="loan" value="hide" checked><label for="ln_hide">표시안함</label></span>
                <span class="designRadio"><input type="radio" id="ln_no" name="loan" value="no"><label for="ln_no">없음</label></span>
                <span class="designRadio"><input type="radio" id="ln_yes" name="loan" value="yes"><label for="ln_yes">있음</label></span>
              </div>
              <p class="form_exp">융자금이 있으면 정확히 적어 주세요.</p>
            </fieldset>
          </div>

          <div class="form_row mt20" data-show="lease">
            <div class="form_group">
              <label class="form_label" for="rg_dep"><span data-lbl-dep>보증금</span> (만원) <span class="marking" data-show="fr"></span></label>
              <div class="form_group_in"><input id="rg_dep" name="dep" type="number" min="0" data-won="won_dep" data-label="보증금" data-req-when="fr"><span class="input_unit">만원</span></div>
              <p class="form_exp amt" id="won_dep" aria-live="polite"></p>
            </div>
            <div class="form_group" data-show="monthly">
              <label class="form_label" for="rg_rent"><span data-lbl-rent>월세</span> (만원) <span class="marking" data-show="fr"></span></label>
              <div class="form_group_in"><input id="rg_rent" name="rent" type="number" min="0" data-won="won_rent" data-label="월세" data-req-when="fr"><span class="input_unit">만원</span></div>
              <p class="form_exp amt" id="won_rent" aria-live="polite"></p>
            </div>
            <div class="form_group wide">
              <span class="designChk plain"><input type="checkbox" id="rg_lien" name="lien"><label for="rg_lien">임차권등기명령 있음 — 임차권 등기가 설정된 매물은 꼭 체크해 주세요</label></span>
            </div>
          </div>

          <div class="form_row mt20" data-show="lease">
            <div class="form_group">
              <label class="form_label" for="rg_prem"><span data-lbl-prem>권리금</span> (만원) <span class="marking" data-show="fr"></span></label>
              <div class="form_group_in"><input id="rg_prem" name="prem" type="number" min="0" data-won="won_prem" data-label="권리금" data-req-when="transfer"><span class="input_unit">만원</span></div>
              <p class="form_exp amt" id="won_prem" aria-live="polite"></p>
            </div>
            <div class="form_group prem_opts">
              <span class="designChk plain" data-show="new"><input type="checkbox" id="rg_noprem" name="noprem"><label for="rg_noprem">권리금 없음 (무권리) — 신규 창업 자리에 자리값이 없을 때</label></span>
              <span class="designChk plain"><input type="checkbox" id="rg_talk" name="talk"><label for="rg_talk">권리금 협의 (금액 비공개) — 고객 화면에는 '협의'로만 보이고, 금액은 담당자만 확인</label></span>
              <p class="prem_show">고객 화면 표시: <b data-prem-show>-</b></p>
            </div>
          </div>

          <div class="form_row mt20">
            <div class="form_group">
              <label class="form_label" for="rg_py">면적 (평)</label>
              <div class="form_group_in"><input id="rg_py" name="py" type="number" min="0" step="0.1" data-m2="m2_py"><span class="input_unit">평</span></div>
              <p class="form_exp amt" id="m2_py" aria-live="polite"></p>
            </div>
            <div class="form_group">
              <p class="form_label" id="fl_lbl">층</p>
              <div class="form_group_in" role="group" aria-labelledby="fl_lbl">
                <label class="sr_only" for="rg_fl">해당 층</label><input id="rg_fl" name="fl" type="number" min="-5"><span class="input_unit">층 /</span>
                <label class="sr_only" for="rg_flt">전체 층</label><input id="rg_flt" name="flt" type="number" min="1"><span class="input_unit">층</span>
              </div>
              <p class="form_exp">0보다 큰 값 · 1평 = 3.3058㎡</p>
            </div>
          </div>
        </section>

        <%-- 12 추가 정보 (11/27 필수 표시 항목) --%>
        <section class="form_sec" aria-labelledby="fs_more">
          <h2 class="form_sec_tit" id="fs_more">추가 정보 <small>매물 상세 「매물 정보」에 그대로 보입니다 · 지금: <b data-type-now>프랜차이즈</b></small></h2>

          <div data-show="transfer">
            <p class="more_grp">필수 입력 <small>양도자가 꼭 넣는 칸</small></p>
            <div class="form_row">
              <fieldset class="form_group">
                <legend class="form_label">운영방식 <span class="marking"></span></legend>
                <div class="opt_list">
                  <span class="designRadio"><input type="radio" id="op_full" name="op" value="풀오토" data-label="운영방식" data-req-when="transfer"><label for="op_full">풀오토</label></span>
                  <span class="designRadio"><input type="radio" id="op_half" name="op" value="반오토"><label for="op_half">반오토</label></span>
                  <span class="designRadio"><input type="radio" id="op_self" name="op" value="점주 영업"><label for="op_self">점주 영업</label></span>
                </div>
              </fieldset>
              <div class="form_group">
                <label class="form_label" for="rg_hour">점주 투입 시간 <span class="marking"></span></label>
                <input id="rg_hour" name="hour" type="text" maxlength="20" placeholder="예: 하루 4시간" data-label="점주 투입 시간" data-req-when="transfer">
              </div>
            </div>
            <div class="form_row">
              <div class="form_group">
                <label class="form_label" for="rg_sales">월 평균매출 (만원) <span class="marking"></span></label>
                <div class="form_group_in"><input id="rg_sales" name="sales" type="number" min="0" data-label="월 평균매출" data-req-when="transfer"><span class="input_unit">만원</span></div>
                <p class="form_exp">대략값도 괜찮습니다 — 담당자가 자료로 확인</p>
              </div>
              <div class="form_group">
                <label class="form_label" for="rg_profit">월순수익 (만원) <span class="marking"></span></label>
                <div class="form_group_in"><input id="rg_profit" name="profit" type="number" min="0" data-label="월순수익" data-req-when="transfer"><span class="input_unit">만원</span></div>
                <p class="form_exp">한 달에 남는 돈, 대략값으로 넣으면 됩니다</p>
              </div>
            </div>
          </div>

          <div data-show="fr">
            <p class="more_grp">선택 입력 <small>알면 넣고, 모르면 비워 두세요 — 담당자가 채웁니다</small></p>
            <div class="form_row">
              <div class="form_group"><label class="form_label" for="rg_mng">관리비 (만원 / 월)</label><input id="rg_mng" name="mng" type="number" min="0"></div>
              <div class="form_group"><label class="form_label" for="rg_park">주차대수 (대)</label><input id="rg_park" name="park" type="number" min="0"></div>
              <div class="form_group"><label class="form_label" for="rg_dir">방향</label><select id="rg_dir" name="dir" data-dir></select></div>
              <div class="form_group">
                <label class="form_label" for="rg_land">대지 평수 (평 · 단독 건물 매장만)</label><input id="rg_land" name="land" type="number" min="0" disabled>
                <span class="designChk plain mt10"><input type="checkbox" id="rg_solo" name="solo"><label for="rg_solo">단독 건물 매장</label></span>
              </div>
              <div class="form_group" data-show="new"><label class="form_label" for="rg_expect">예상 월매출 (만원 · 본사 제시)</label><input id="rg_expect" name="expect" type="number" min="0"><p class="form_exp">고객 화면에 「추정」으로 표시</p></div>
              <div class="form_group" data-show="transfer"><label class="form_label" for="rg_ysales">연간 평균매출 (만원 · 연간 실적)</label><input id="rg_ysales" name="ysales" type="number" min="0"><p class="form_exp">비우면 월 평균 × 12 (추정)</p></div>
              <div class="form_group" data-show="transfer"><label class="form_label" for="rg_yprofit">연간 순수익 (만원 · 연간 실적)</label><input id="rg_yprofit" name="yprofit" type="number" min="0"><p class="form_exp">비우면 월순수익 × 12 (추정)</p></div>
            </div>
          </div>

          <div data-show="re">
            <div class="form_row">
              <div class="form_group" data-show="lease notland"><label class="form_label" for="rg_mng2">관리비 (만원 / 월)</label><input id="rg_mng2" name="mng2" type="number" min="0"></div>
              <div class="form_group" data-show="sale bldg"><label class="form_label" for="rg_yield">수익률 (% · 연)</label><input id="rg_yield" name="yield" type="number" min="0" step="0.1"></div>
              <div class="form_group" data-show="sale bldg">
                <p class="form_label" id="tot_lbl">총 보증금 / 월세</p>
                <div class="form_group_in" role="group" aria-labelledby="tot_lbl">
                  <label class="sr_only" for="rg_tdep">총 보증금</label><input id="rg_tdep" type="number" min="0"><span class="input_unit">만원 /</span>
                  <label class="sr_only" for="rg_trent">총 월세</label><input id="rg_trent" type="number" min="0"><span class="input_unit">만원</span>
                </div>
              </div>
              <div class="form_group" data-show="notapt"><label class="form_label" for="rg_land2">대지 평수 (평 · 건물 전체 땅 넓이)</label><input id="rg_land2" name="land2" type="number" min="0"></div>
              <div class="form_group" data-show="sale bldg"><label class="form_label" for="rg_barea">건축면적 (평)</label><input id="rg_barea" type="number" min="0"></div>
              <div class="form_group" data-show="sale bldg"><label class="form_label" for="rg_tarea">연면적 (평)</label><input id="rg_tarea" type="number" min="0"></div>
              <div class="form_group"><label class="form_label" for="rg_zone">용도지구</label>
                <select id="rg_zone"><option value="">선택</option><option>일반상업지역</option><option>근린상업지역</option><option>준주거지역</option><option>제2종일반주거지역</option><option>준공업지역</option><option>기타</option></select></div>
              <div class="form_group" data-show="lease notland"><label class="form_label" for="rg_park2">주차대수 (대)</label><input id="rg_park2" type="number" min="0"></div>
              <div class="form_group" data-show="notland"><label class="form_label" for="rg_dir2">방향</label><select id="rg_dir2" data-dir></select></div>
              <div class="form_group" data-show="notland"><label class="form_label" for="rg_elev">엘리베이터</label><select id="rg_elev"><option value="">선택</option><option>있음</option><option>없음</option></select></div>
              <div class="form_group"><label class="form_label" for="rg_move">입주 가능일</label><input id="rg_move" type="text" maxlength="20" placeholder="예: 즉시 입주"></div>
              <div class="form_group" data-show="lease shop"><label class="form_label" for="rg_reco">추천 업종</label><input id="rg_reco" type="text" maxlength="30" placeholder="예: 카페 · 베이커리"></div>
              <div class="form_group" data-show="res">
                <p class="form_label" id="room_lbl">방 / 욕실</p>
                <div class="form_group_in" role="group" aria-labelledby="room_lbl">
                  <label class="sr_only" for="rg_room">방 수</label><input id="rg_room" type="number" min="0"><span class="input_unit">방 /</span>
                  <label class="sr_only" for="rg_bath">욕실 수</label><input id="rg_bath" type="number" min="0"><span class="input_unit">욕실</span>
                </div>
              </div>
            </div>
            <div class="unit_box" data-show="sale bldg">
              <p class="form_label">호실별 보증금 / 월세</p>
              <ul class="unit_list" data-units></ul>
              <button class="btn btn-line-dark sm" type="button" data-add-unit><i class="bx bx-plus" aria-hidden="true"></i>호실 추가</button>
            </div>
          </div>
        </section>

        <%-- 7 위치 --%>
        <section class="form_sec" aria-labelledby="fs_loc">
          <h2 class="form_sec_tit" id="fs_loc">위치</h2>
          <div class="loc_split">
            <div class="loc_left">
              <div class="form_group">
                <p class="form_label" id="loc_lbl">소재지 <span class="marking"></span></p>
                <div class="loc_sel" role="group" aria-labelledby="loc_lbl">
                  <label class="sr_only" for="rg_sido">시 · 도</label>
                  <select id="rg_sido" name="sido" required data-label="소재지"><option value="">시 · 도</option><option>대구광역시</option><option>경상북도</option></select>
                  <label class="sr_only" for="rg_gu">시 · 군 · 구</label>
                  <select id="rg_gu" name="gu" disabled><option value="">시 · 군 · 구</option></select>
                  <label class="sr_only" for="rg_dong">읍 · 면 · 동</label>
                  <select id="rg_dong" name="dong" disabled data-show="re"><option value="">읍 · 면 · 동</option></select>
                </div>
                <p class="form_exp" data-show="fr">프랜차이즈는 시까지만 고릅니다 — 구 · 동 · 상세주소는 받지 않음</p>
                <p class="form_exp" data-show="re">시 · 도를 바꾸면 아래 칸 목록이 따라 바뀝니다. 상세주소는 받지 않습니다 — 정확한 위치는 담당자가 통화로 확인</p>
              </div>
              <p class="rule_box"><i class="bx bx-show" aria-hidden="true"></i>고객 화면에는 프랜차이즈는 시까지 , 부동산은 동까지 만 보입니다 — 지금 표시: <b data-show-now>대구광역시</b></p>
              <fieldset class="form_group">
                <legend class="form_label">지도위치표시</legend>
                <div class="opt_list">
                  <span class="designRadio"><input type="radio" id="mp_on" name="mapshow" value="on" checked><label for="mp_on">표시함</label></span>
                  <span class="designRadio"><input type="radio" id="mp_off" name="mapshow" value="off"><label for="mp_off">표시안함</label></span>
                </div>
              </fieldset>
            </div>
            <div class="loc_right">
              <div class="map_box form_map" data-map>
                <div class="map_view">
                  <div class="map_layer">
                    <img src="${pageContext.request.contextPath}/img/sian_13/map-city.svg" alt="" width="1200" height="800">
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
              <p class="form_exp">지도를 누르면 소재지(시 · 구 · 동)가 자동으로 채워집니다. 마우스 휠 · 두 손가락으로 확대 · 축소, 끌어서 이동 — [처음 위치]로 되돌립니다.</p>
            </div>
          </div>

          <div class="bldg_box" data-show="re">
            <p class="more_grp">건물 · 매물 정보 <small>매물 유형에 따라 칸이 바뀜 (지금: <b data-type-now2>상가</b>)</small></p>
            <div class="form_row" data-bldg></div>
          </div>
        </section>

        <%-- 6 사진 --%>
        <section class="form_sec" aria-labelledby="fs_photo">
          <h2 class="form_sec_tit" id="fs_photo">사진</h2>
          <div class="designFile">
            <input type="file" id="rg_photo" name="photo" accept="image/*" multiple>
            <label for="rg_photo"><i class="bx bx-image-add" aria-hidden="true"></i>사진 선택</label>
            <span class="file_name" data-file-name>선택한 사진 없음</span>
          </div>
          <ul class="photo_slots" data-slots aria-label="올린 사진"></ul>
          <p class="form_exp">첫 장이 대표 사진이 됩니다. 형식 · 용량 · 개수 제한 <em class="wait_txt">회신 대기</em></p>
        </section>

        <div class="agree_box">
          <span class="designChk plain"><input type="checkbox" id="rg_agree" name="agree" required data-label="개인정보 수집 · 이용"><label for="rg_agree">개인정보 수집 · 이용에 동의합니다 <span class="marking"></span></label></span>
          <button class="btn btn-line-dark sm" type="button" aria-expanded="false" aria-controls="rg_policy" data-policy>내용 보기</button>
          <div class="policy" id="rg_policy" hidden>
            <p>수집 항목: 성함, 연락처 / 목적: 매물 등록 확인 · 승인 안내 / 보유 기간: 매물 공개 종료 후 1년. 동의를 거부할 수 있으나, 거부하면 매물 등록을 할 수 없습니다. 동의 일시가 기록됩니다.</p>
          </div>
        </div>
        <div class="btn_submit"><button class="btn btn-primary lg" type="submit">매물 등록 신청</button></div>
      </form>

      <div class="done_box" data-done hidden tabindex="-1">
        <i class="bx bx-check-circle" aria-hidden="true"></i>
        <h2 class="done_tit">등록 신청이 접수되었습니다</h2>
        <p class="done_no">접수번호 <strong data-done-no>R-261209-0042</strong><button class="btn btn-line-dark sm" type="button" data-copy-no><i class="bx bx-copy" aria-hidden="true"></i>번호 복사</button></p>
        <p class="done_txt">같은 번호를 <b data-done-tel>010-****-5678</b> 로 문자 보내 드렸습니다.</p>
        <p class="done_txt">담당자가 내용을 확인 · 승인한 뒤 목록 · 지도에 공개합니다. 확인 중 궁금한 점이 있으면 남기신 연락처로 전화드리고, 공개되면 문자로 알려 드립니다.</p>
        <p class="done_txt">수정 · 내리기 요청이나 문의는 대표 전화 <a href="tel:053-269-5699" class="txt_num">053-269-5699</a> 로 접수번호를 말씀해 주세요.</p>
        <div class="btn_wrap">
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_13/item/register/registerForm.jsp">매물 하나 더 등록하기</a>
          <a class="btn btn-line-dark" href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp">메인으로</a>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
