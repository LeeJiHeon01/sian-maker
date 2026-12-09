<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-14 지도로 찾기 (전체 화면 지도): 일반 머리줄 · 띠 공지 · 빠른 메뉴 · 푸터 없이 얇은 상단 바(로고 · 제목 · 종류 탭 · 검색 · 닫기 ✕)
     → 한 줄 필터 → 왼쪽 큰 지도 + 오른쪽 목록 400. 프랜차이즈는 시 · 군 묶음 원, 부동산은 구 · 동 묶음 · 핀(160% 이상) --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>지도로 찾기 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/map/search/mapSearch.js" defer></script>
</head>
<body data-page="map" class="map_page" data-ctx="${pageContext.request.contextPath}">
  <a class="skip_link" href="#ms_list">목록 바로가기</a>
  <header class="ms_bar">
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp" aria-label="상권닥터 메인으로">
      <img src="${pageContext.request.contextPath}/img/sian_13/logo-symbol.png" alt="" width="34" height="34"><span class="logo_txt">상권닥터</span>
    </a>
    <h1 class="ms_tit">지도로 찾기</h1>
    <div class="mv_tabs ms_tabs" role="tablist" aria-label="매물 종류">
      <button type="button" role="tab" id="mk_all" aria-selected="true" aria-controls="ms_main" data-kind="all">전체</button>
      <button type="button" role="tab" id="mk_fr" aria-selected="false" aria-controls="ms_main" data-kind="fr" tabindex="-1">프랜차이즈</button>
      <button type="button" role="tab" id="mk_re" aria-selected="false" aria-controls="ms_main" data-kind="re" tabindex="-1">부동산</button>
    </div>
    <form class="ms_search" role="search" data-search>
      <label class="sr_only" for="ms_q">지하철역 · 동 · 브랜드 검색</label>
      <i class="bx bx-search" aria-hidden="true"></i>
      <input id="ms_q" type="search" maxlength="30" placeholder="지하철역 · 동 · 브랜드 검색">
    </form>
    <a class="ms_close" href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp" data-close aria-label="지도로 찾기 닫기 (이전 화면으로)"><i class="bx bx-x" aria-hidden="true"></i></a>
  </header>

  <section class="ms_filter" aria-label="검색 조건">
    <div class="filter_bar" data-filter>
      <div class="flt_item">
        <button class="flt_btn" type="button" aria-expanded="false" aria-controls="mf_type" data-sum="type"><span>매물 유형</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
        <div class="flt_layer" id="mf_type" hidden>
          <p class="flt_tit">매물 유형 <small class="txt_gray">복수 선택</small></p>
          <div class="chip_grp" data-for="fr"><p class="chip_grp_tit">프랜차이즈 업종</p><div class="chip_list" data-group="cate"></div></div>
          <div class="chip_grp" data-for="re"><p class="chip_grp_tit">부동산 유형</p><div class="chip_list" data-group="rtype"></div></div>
        </div>
      </div>
      <div class="flt_item">
        <button class="flt_btn" type="button" aria-expanded="false" aria-controls="mf_trade" data-sum="trade"><span>거래 유형</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
        <div class="flt_layer" id="mf_trade" hidden>
          <p class="flt_tit">거래 유형 <small class="txt_gray">복수 선택</small></p>
          <div class="chip_grp" data-for="fr"><p class="chip_grp_tit">프랜차이즈</p><div class="chip_list" data-group="trade"><button class="chip" type="button" aria-pressed="false" data-val="양도">양도</button></div></div>
          <div class="chip_grp" data-for="re"><p class="chip_grp_tit">부동산</p><div class="chip_list" data-group="trade">
            <button class="chip" type="button" aria-pressed="false" data-val="매매">매매</button>
            <button class="chip" type="button" aria-pressed="false" data-val="전세">전세</button>
            <button class="chip" type="button" aria-pressed="false" data-val="월세">월세</button>
          </div></div>
          <p class="flt_note">'양도'는 프랜차이즈 매물에만 표기합니다.</p>
        </div>
      </div>
      <div class="flt_item">
        <button class="flt_btn" type="button" aria-expanded="false" aria-controls="mf_area" data-sum="region"><span>지역</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
        <div class="flt_layer" id="mf_area" hidden>
          <p class="flt_tit">지역</p>
          <div class="flt_sel">
            <label class="sr_only" for="ms_sido">시 · 도</label>
            <select id="ms_sido"><option value="">대구광역시 · 경상북도</option><option>대구광역시</option><option>경상북도</option></select>
            <label class="sr_only" for="ms_gu">시 · 군 · 구</label>
            <select id="ms_gu" disabled><option value="">시 · 군 · 구 전체</option></select>
            <label class="sr_only" for="ms_dong">동</label>
            <select id="ms_dong" disabled><option value="">동 전체</option></select>
          </div>
          <p class="flt_note">고른 지역으로 지도를 옮깁니다. 프랜차이즈 매물은 시 · 군까지만 걸러지고, 동은 부동산 매물에만 적용됩니다.</p>
        </div>
      </div>
      <div class="flt_item">
        <button class="flt_btn" type="button" aria-expanded="false" aria-controls="mf_price" data-sum="price"><span>가격</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
        <div class="flt_layer" id="mf_price" hidden>
          <div data-for="fr">
            <p class="flt_tit">권리금 (프랜차이즈)</p>
            <div class="chip_list" data-group="prem">
              <button class="chip" type="button" aria-pressed="false" data-val="lt1">1억 미만</button>
              <button class="chip" type="button" aria-pressed="false" data-val="1to2">1억~2억</button>
              <button class="chip" type="button" aria-pressed="false" data-val="2to5">2억~5억</button>
              <button class="chip" type="button" aria-pressed="false" data-val="gt5">5억 이상</button>
            </div>
          </div>
          <div data-for="re">
            <div class="range_box mt20" data-range="dep">
              <p class="flt_tit">보증금 (부동산)</p>
              <div class="range_track"><span class="range_fill"></span>
                <input type="range" min="0" max="10000" step="500" aria-label="보증금 최소"><input type="range" min="0" max="10000" step="500" aria-label="보증금 최대">
              </div>
              <div class="range_scale" aria-hidden="true"><span>0</span><span>5,000만</span><span>1억~</span></div>
              <div class="range_num"><input type="number" min="0" step="500" aria-label="보증금 최소 (만원)"><span>~</span><input type="number" min="0" step="500" aria-label="보증금 최대 (만원)"></div>
            </div>
            <div class="range_box mt20" data-range="rent">
              <p class="flt_tit">월세 (부동산)</p>
              <div class="range_track"><span class="range_fill"></span>
                <input type="range" min="0" max="500" step="10" aria-label="월세 최소"><input type="range" min="0" max="500" step="10" aria-label="월세 최대">
              </div>
              <div class="range_scale" aria-hidden="true"><span>0</span><span>250만</span><span>500만~</span></div>
              <div class="range_num"><input type="number" min="0" step="10" aria-label="월세 최소 (만원)"><span>~</span><input type="number" min="0" step="10" aria-label="월세 최대 (만원)"></div>
            </div>
          </div>
          <p class="flt_note">만원 단위. 프랜차이즈는 권리금, 부동산은 보증금 · 월세로 거릅니다.</p>
        </div>
      </div>
      <div class="flt_item">
        <button class="flt_btn" type="button" aria-expanded="false" aria-controls="mf_size" data-sum="size"><span>면적</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
        <div class="flt_layer" id="mf_size" hidden>
          <div class="range_box" data-range="size">
            <p class="flt_tit">면적 (평 · 전용면적 기준)</p>
            <div class="range_track"><span class="range_fill"></span>
              <input type="range" min="0" max="100" step="1" aria-label="최소 면적"><input type="range" min="0" max="100" step="1" aria-label="최대 면적">
            </div>
            <div class="range_scale" aria-hidden="true"><span>0</span><span>50평</span><span>100평~</span></div>
            <div class="range_num"><input type="number" min="0" aria-label="최소 (평)"><span>~</span><input type="number" min="0" aria-label="최대 (평)"></div>
            <p class="range_note"></p>
          </div>
          <p class="flt_note">두 종류에 함께 적용 · 종류 탭에 따라 해당 항목만 보입니다</p>
        </div>
      </div>
      <button class="flt_reset" type="button" data-reset><i class="bx bx-revision" aria-hidden="true"></i>초기화</button>
    </div>
  </section>

  <main id="main" class="ms_wrap">
  <div class="ms_main re_split" id="ms_main" role="tabpanel" aria-labelledby="mk_all" data-view="map">
    <section class="re_map ms_map" aria-label="매물 지도 (프랜차이즈 시 · 군 단위, 부동산 동 단위)">
      <div class="map_box" data-map>
        <div class="map_view">
          <div class="map_layer">
            <img src="${pageContext.request.contextPath}/img/sian_13/map-region.svg" alt="" width="1200" height="800">
            <div data-pins></div>
          </div>
        </div>
        <div class="map_ctrl">
          <button type="button" data-zoom="in" aria-label="지도 확대"><i class="bx bx-plus" aria-hidden="true"></i></button>
          <button type="button" data-zoom="out" aria-label="지도 축소"><i class="bx bx-minus" aria-hidden="true"></i></button>
          <span data-zoom-val aria-live="polite">100%</span>
          <button type="button" data-zoom="reset" aria-label="대구 · 경북 전체로"><i class="bx bx-current-location" aria-hidden="true"></i></button>
        </div>
        <button class="map_full btn btn-line-dark sm" type="button" aria-pressed="false" data-full><i class="bx bx-expand-alt" aria-hidden="true"></i><span>지도 전체 보기</span></button>
        <p class="map_legend"><span><i class="lg_city" aria-hidden="true"></i>프랜차이즈 · 시 · 군 단위</span><span><i class="lg_re" aria-hidden="true"></i>부동산 · 동 단위</span><span data-scale-note>대구 · 경북 전체 · 확대하면 동 단위</span></p>
      </div>
    </section>
    <section class="re_list ms_list" id="ms_list" aria-labelledby="ms_list_t" tabindex="-1">
      <div class="bbs_top">
        <h2 class="total" id="ms_list_t">검색 결과 <b data-count>0</b>건</h2>
        <label class="sr_only" for="ms_sort">정렬</label>
        <select id="ms_sort" class="sort_sel">
          <option value="new">최신순</option>
          <option value="price">권리금 · 보증금 낮은순</option>
          <option value="rent">월세 낮은순</option>
          <option value="size">면적 넓은순</option>
        </select>
      </div>
      <p class="ms_city_on" data-city-on hidden><span data-city-txt></span><button class="btn btn-line-dark sm" type="button" data-city-off>전체 다시 보기<i class="bx bx-x" aria-hidden="true"></i></button></p>
      <ul class="re_list_ul" aria-busy="true" data-list></ul>
      <button class="more_btn" type="button" data-more hidden>더 보기 (20건씩)<i class="bx bx-chevron-down" aria-hidden="true"></i></button>
    </section>
    <button class="view_toggle btn btn-dark" type="button" data-toggle-view aria-pressed="false"><i class="bx bx-list-ul" aria-hidden="true"></i><span>목록 보기</span></button>
  </div>
  </main>

  <nav aria-label="시안 도구"><a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp"><i class="bx bx-chevron-left" aria-hidden="true"></i> 시안 목록 <b>13</b></a></nav>
</body>
</html>
