<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-02 부동산 목록 · 지도: 지도 위 한 줄 필터(지역 · 매물 유형 · 거래 유형 · 가격 · 면적 · 층수 · 사용승인일 · 상세조건 · 거래가능만)
     PC 왼쪽 목록 · 오른쪽 큰 지도 / 모바일 지도 전체 + 목록 보기 전환. 부동산 매물만 다룬다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>부동산 매물 · 지도 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/realestate/list/realestateList.js" defer></script>
</head>
<body data-page="realestate" data-notice="대구 · 경북 전 지역 매물 상담 053-269-5699" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="sub_wrap re_page" tabindex="-1">
    <div class="sub_top slim">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">부동산</li>
          </ol>
        </nav>
        <h1 class="sub_tit">부동산</h1>
      </div>
    </div>

    <div class="re_filter">
      <div class="inner">
        <div class="filter_bar" data-filter>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_area" data-sum="region"><span>지역</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_area" hidden>
              <p class="flt_tit">지역</p>
              <div class="flt_sel">
                <label class="sr_only" for="rg_sido">시 · 도</label>
                <select id="rg_sido"><option value="">시 · 도</option><option>대구광역시</option><option>경상북도</option></select>
                <label class="sr_only" for="rg_gu">시 · 군 · 구</label>
                <select id="rg_gu" disabled><option value="">시 · 군 · 구</option></select>
                <label class="sr_only" for="rg_dong">동</label>
                <select id="rg_dong" disabled><option value="">동</option></select>
              </div>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_type" data-sum="type"><span>매물 유형</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_type" hidden>
              <p class="flt_tit">매물 유형 <small class="txt_gray">복수 선택</small></p>
              <div class="chip_grp"><p class="chip_grp_tit">상업용</p><div class="chip_list" data-group="type" data-of="biz"></div></div>
              <div class="chip_grp"><p class="chip_grp_tit">주거용</p><div class="chip_list" data-group="type" data-of="res"></div></div>
              <p class="flt_note">주거용을 고르면 상세조건에 주거용 항목(풀옵션 · 에어컨 · 복층 등)이 열립니다.</p>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_trade" data-sum="trade"><span>거래 유형</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_trade" hidden>
              <p class="flt_tit">거래 유형 <small class="txt_gray">복수 선택</small></p>
              <div class="chip_list" data-group="trade">
                <button class="chip" type="button" aria-pressed="false" data-val="매매">매매</button>
                <button class="chip" type="button" aria-pressed="false" data-val="전세">전세</button>
                <button class="chip" type="button" aria-pressed="false" data-val="월세">월세</button>
              </div>
              <p class="flt_note">'양도'는 프랜차이즈 매물에만 표기합니다(부동산 필터에서 제외).</p>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_price" data-sum="price"><span data-price-lbl>보증금</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_price" hidden>
              <div class="range_box" data-range="dep">
                <p class="flt_tit" id="rg_dep_t" data-price-tit>보증금 (만원)</p>
                <div class="range_track"><span class="range_fill"></span>
                  <input type="range" min="0" max="10000" step="500" aria-label="최소 금액">
                  <input type="range" min="0" max="10000" step="500" aria-label="최대 금액">
                </div>
                <div class="range_scale" aria-hidden="true"><span>0</span><span data-mid>5,000만</span><span data-end>1억~</span></div>
                <div class="range_num">
                  <input type="number" min="0" step="500" aria-label="최소 (만원)"><span>~</span><input type="number" min="0" step="500" aria-label="최대 (만원)">
                </div>
              </div>
              <div class="range_box mt20" data-range="rent">
                <p class="flt_tit">월세 (만원)</p>
                <div class="range_track"><span class="range_fill"></span>
                  <input type="range" min="0" max="500" step="10" aria-label="월세 최소">
                  <input type="range" min="0" max="500" step="10" aria-label="월세 최대">
                </div>
                <div class="range_scale" aria-hidden="true"><span>0</span><span>250만</span><span>500만~</span></div>
                <div class="range_num">
                  <input type="number" min="0" step="10" aria-label="월세 최소 (만원)"><span>~</span><input type="number" min="0" step="10" aria-label="월세 최대 (만원)">
                </div>
              </div>
              <p class="flt_note">막대를 끌거나 숫자를 입력(만원). 거래 유형에 따라 보증금 · 월세 · 매매가</p>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_size" data-sum="size"><span>면적</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_size" hidden>
              <div class="range_box" data-range="size">
                <p class="flt_tit">전용면적 (평)</p>
                <div class="range_track"><span class="range_fill"></span>
                  <input type="range" min="0" max="100" step="1" aria-label="최소 면적">
                  <input type="range" min="0" max="100" step="1" aria-label="최대 면적">
                </div>
                <div class="range_scale" aria-hidden="true"><span>0</span><span>50평</span><span>100평~</span></div>
                <div class="range_num">
                  <input type="number" min="0" aria-label="최소 (평)"><span>~</span><input type="number" min="0" aria-label="최대 (평)">
                </div>
                <p class="range_note"></p>
              </div>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_floor" data-sum="floor"><span>층수</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_floor" hidden>
              <p class="flt_tit">층수 <small class="txt_gray">중복 선택 가능</small></p>
              <div class="chip_list" data-group="floor">
                <button class="chip" type="button" aria-pressed="false" data-val="b1">지하1층</button>
                <button class="chip" type="button" aria-pressed="false" data-val="1">1층</button>
                <button class="chip" type="button" aria-pressed="false" data-val="2">2층</button>
                <button class="chip" type="button" aria-pressed="false" data-val="low">저층</button>
                <button class="chip" type="button" aria-pressed="false" data-val="mid">중층</button>
                <button class="chip" type="button" aria-pressed="false" data-val="high">고층</button>
              </div>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_year" data-sum="year"><span>사용승인일</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_year" hidden>
              <div class="range_box" data-range="year">
                <p class="flt_tit">사용승인일로부터 지난 햇수</p>
                <div class="range_track"><span class="range_fill"></span>
                  <input type="range" min="0" max="35" step="5" aria-label="최소 햇수">
                  <input type="range" min="0" max="35" step="5" aria-label="최대 햇수">
                </div>
                <div class="range_scale year" aria-hidden="true"><span>최소</span><span>5년</span><span>10년</span><span>15년</span><span>20년</span><span>25년</span><span>30년</span><span>최대</span></div>
                <div class="range_num">
                  <input type="number" min="0" max="35" step="5" aria-label="최소 (년)"><span>~</span><input type="number" min="0" max="35" step="5" aria-label="최대 (년)">
                </div>
              </div>
              <p class="flt_note">건축물대장 기준. 예: 5년 ~ 15년</p>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_opt" data-sum="opt"><span>상세조건</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_opt" hidden>
              <p class="flt_tit">상세조건</p>
              <div class="chip_list" data-group="opt">
                <button class="chip" type="button" aria-pressed="false" data-val="park">주차 가능</button>
                <button class="chip" type="button" aria-pressed="false" data-val="elev">엘리베이터</button>
              </div>
              <div class="chip_grp mt20" data-res-opts hidden>
                <p class="chip_grp_tit">주거용 매물</p>
                <div class="chip_list" data-group="opt">
                  <button class="chip" type="button" aria-pressed="false" data-val="full">풀옵션</button>
                  <button class="chip" type="button" aria-pressed="false" data-val="aircon">에어컨</button>
                  <button class="chip" type="button" aria-pressed="false" data-val="duplex">복층</button>
                  <button class="chip" type="button" aria-pressed="false" data-val="veranda">베란다</button>
                  <button class="chip" type="button" aria-pressed="false" data-val="terrace">테라스</button>
                  <button class="chip" type="button" aria-pressed="false" data-val="yard">마당</button>
                </div>
              </div>
              <p class="flt_note">매물 유형에서 주거용(아파트 · 빌라 · 오피스텔 · 원룸 · 단독 등)을 고르면 주거용 항목이 함께 보입니다.</p>
            </div>
          </div>
          <label class="flt_check"><input type="checkbox" data-deal> 거래가능만</label>
          <button class="flt_reset" type="button" data-reset><i class="bx bx-revision" aria-hidden="true"></i>초기화</button>
        </div>
        <p class="map_link"><i class="bx bx-map-alt" aria-hidden="true"></i>프랜차이즈와 함께 지도로 보기 → <a href="${pageContext.request.contextPath}/jsp/sian_13/map/search/mapSearch.jsp">지도로 찾기</a></p>
      </div>
    </div>

    <div class="re_split" data-view="map">
      <section class="re_list" aria-labelledby="re_list_t">
        <div class="bbs_top">
          <h2 class="total" id="re_list_t">검색 결과 <b data-count>0</b>건</h2>
          <label class="sr_only" for="re_sort">정렬</label>
          <select id="re_sort" class="sort_sel">
            <option value="new">최신순</option>
            <option value="dep">보증금 낮은순</option>
            <option value="rent">월세 낮은순</option>
            <option value="size">면적 넓은순</option>
          </select>
        </div>
        <ul class="re_list_ul" aria-busy="true" data-list></ul>
        <button class="more_btn" type="button" data-more hidden>더 보기<i class="bx bx-chevron-down" aria-hidden="true"></i></button>
      </section>

      <section class="re_map" aria-label="매물 지도 (동 단위)">
        <div class="map_box" data-map>
          <div class="map_view">
            <div class="map_layer">
              <img src="${pageContext.request.contextPath}/img/sian_13/map-city.svg" alt="" width="1200" height="800">
              <div class="map_pins" data-pins></div>
            </div>
          </div>
          <div class="map_ctrl">
            <button type="button" data-zoom="in" aria-label="지도 확대"><i class="bx bx-plus" aria-hidden="true"></i></button>
            <button type="button" data-zoom="out" aria-label="지도 축소"><i class="bx bx-minus" aria-hidden="true"></i></button>
            <span data-zoom-val aria-live="polite">100%</span>
            <button type="button" data-zoom="reset" aria-label="처음 위치 · 내 위치로"><i class="bx bx-current-location" aria-hidden="true"></i></button>
          </div>
          <button class="map_full btn btn-line-dark sm" type="button" aria-pressed="false" data-full><i class="bx bx-expand-alt" aria-hidden="true"></i><span>지도 전체 보기</span></button>
          <p class="map_legend"><span>휠 · ＋ － 로 확대 (100~300%) · 핀을 누르면 매물 상세로</span></p>
        </div>
      </section>

      <button class="view_toggle btn btn-dark" type="button" data-toggle-view aria-pressed="false"><i class="bx bx-list-ul" aria-hidden="true"></i><span>목록 보기</span></button>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
