<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 13 컴포넌트 모음 — 메인 조각을 main.css 없이 layout.css · common.css 만으로 불러 본 화면 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>컴포넌트 모음 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="uic_wrap" tabindex="-1">
    <div class="inner">
      <h1 class="main_tit">컴포넌트 모음</h1>
      <p class="main_exp">상권닥터(시안 13) 메인에 쓰인 조각입니다. 색 · 글꼴은 css/sian_13/layout.css 의 토큰에서 옵니다.</p>

      <section class="uic_sec" aria-labelledby="u_btn">
        <h2 class="uic_tit" id="u_btn">버튼 · 배지 · 종류 표시 <code>common.css</code></h2>
        <div class="uic_row">
          <a class="btn btn-primary" href="#" data-soon>매물 등록하기</a>
          <a class="btn btn-line-primary" href="#" data-soon><i class="bx bx-map-alt" aria-hidden="true"></i>지도로 찾기</a>
          <a class="btn btn-line-dark sm" href="#" data-soon>다시 불러오기</a>
          <a class="btn btn-danger" href="#" data-soon>삭제</a>
          <a class="link_more" href="#" data-soon>전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
        </div>
        <div class="uic_row">
          <span class="badge deal">거래가능</span>
          <span class="badge urgent">급매</span>
          <span class="badge talk">협의중</span>
          <span class="badge new">NEW</span>
          <span class="badge new_open">신규 창업</span>
          <span class="kind_lbl fr">프랜차이즈</span>
          <span class="kind_lbl re">부동산</span>
        </div>
      </section>

      <section class="uic_sec" aria-labelledby="u_rank">
        <h2 class="uic_tit" id="u_rank">주간 조회 순위 줄 <code>UI.initRank</code></h2>
        <div class="rank_bar" data-state="closed">
          <p class="rank_lbl" id="rank_t"><i class="bx bx-trending-up" aria-hidden="true"></i>주간 조회 순위</p>
          <ol class="rank_roll" aria-labelledby="rank_t"></ol>
          <p class="rank_date txt_num">11. 2. ~ 11. 8. 기준</p>
          <div class="rank_ctrl">
            <button class="rank_stop" type="button" aria-pressed="false" aria-label="순위 자동 넘김 정지"></button>
            <button class="rank_more" type="button" aria-expanded="false" aria-controls="rank_all" aria-label="주간 조회 순위 1~8위 펼치기"><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
          </div>
          <ol class="rank_all" id="rank_all" aria-label="주간 조회 순위 1~8위" hidden></ol>
        </div>
      </section>

      <section class="uic_sec" aria-labelledby="u_cate">
        <h2 class="uic_tit" id="u_cate">업종 칸 <code>UI.cateTile</code></h2>
        <ul class="uic_cate" data-ui="cate"></ul>
      </section>

      <section class="uic_sec" aria-labelledby="u_fr">
        <h2 class="uic_tit" id="u_fr">프랜차이즈 카드 (상가모아형) <code>UI.frCard</code></h2>
        <ul class="card_list" data-ui="fr"></ul>
      </section>

      <section class="uic_sec" aria-labelledby="u_re">
        <h2 class="uic_tit" id="u_re">부동산 카드 · 가로형 <code>UI.reCard</code></h2>
        <ul class="card_list" data-ui="re"></ul>
        <ul class="card_list uic_rows" data-ui="row"></ul>
      </section>

      <section class="uic_sec" aria-labelledby="u_flt">
        <h2 class="uic_tit" id="u_flt">한 줄 필터 단추 · 칩 · 범위 슬라이더 <code>UI.initFilters · UI.initChips · UI.rangeSlider</code></h2>
        <div class="filter_bar" data-filter>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="u_fl1" data-sum="cate"><span>권리금</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="u_fl1" hidden>
              <p class="flt_tit">권리금</p>
              <div class="chip_list" data-group="cate">
                <button class="chip" type="button" aria-pressed="false" data-val="lt1">1억 미만</button>
                <button class="chip" type="button" aria-pressed="true" data-val="1to2">1억~2억</button>
              </div>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="u_fl2"><span>면적</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="u_fl2" hidden>
              <div class="range_box" data-range="size">
                <p class="flt_tit">전용면적 (평)</p>
                <div class="range_track"><span class="range_fill"></span>
                  <input type="range" min="0" max="100" step="1" aria-label="최소 면적"><input type="range" min="0" max="100" step="1" aria-label="최대 면적">
                </div>
                <div class="range_num"><input type="number" min="0" aria-label="최소 (평)"><span>~</span><input type="number" min="0" aria-label="최대 (평)"></div>
                <p class="range_note"></p>
              </div>
            </div>
          </div>
          <label class="flt_check"><input type="checkbox"> 거래가능만</label>
        </div>
      </section>

      <section class="uic_sec" aria-labelledby="u_map">
        <h2 class="uic_tit" id="u_map">지도 · 핀 <code>UI.initMap · UI.pin</code></h2>
        <div class="map_box uic_map" data-map>
          <div class="map_view"><div class="map_layer">
            <img src="${pageContext.request.contextPath}/img/sian_13/map-city.svg" alt="" width="1200" height="800">
            <div data-pins></div>
          </div></div>
          <div class="map_ctrl">
            <button type="button" data-zoom="in" aria-label="지도 확대"><i class="bx bx-plus" aria-hidden="true"></i></button>
            <button type="button" data-zoom="out" aria-label="지도 축소"><i class="bx bx-minus" aria-hidden="true"></i></button>
            <span data-zoom-val>100%</span>
            <button type="button" data-zoom="reset" aria-label="처음 위치로"><i class="bx bx-current-location" aria-hidden="true"></i></button>
          </div>
        </div>
      </section>

      <section class="uic_sec" aria-labelledby="u_form">
        <h2 class="uic_tit" id="u_form">폼 칸 · 선택 · 파일 · 완료 상자 <code>UI.checkForm · UI.bindHelpers</code></h2>
        <form class="uic_form" novalidate>
          <div class="form_row">
            <div class="form_group"><label class="form_label" for="u_tel">연락처 <span class="marking"></span></label><input id="u_tel" type="tel" required data-check="phone" placeholder="010-0000-0000"></div>
            <div class="form_group"><label class="form_label" for="u_dep">보증금 (만원)</label><div class="form_group_in"><input id="u_dep" type="number" min="0" value="12000" data-won="u_won"><span class="input_unit">만원</span></div><p class="form_exp amt" id="u_won"></p></div>
            <fieldset class="form_group"><legend class="form_label">운영방식</legend><div class="opt_list">
              <span class="designRadio"><input type="radio" id="u_r1" name="u_r" checked><label for="u_r1">풀오토</label></span>
              <span class="designRadio"><input type="radio" id="u_r2" name="u_r"><label for="u_r2">반오토</label></span>
            </div></fieldset>
          </div>
          <div class="form_row">
            <div class="form_group wide"><div class="designFile"><input type="file" id="u_file"><label for="u_file"><i class="bx bx-image-add" aria-hidden="true"></i>사진 선택</label><span class="file_name">선택한 사진 없음</span></div></div>
          </div>
          <div class="btn_submit"><button class="btn btn-primary" type="submit">검사해 보기</button></div>
        </form>
      </section>

      <section class="uic_sec" aria-labelledby="u_story">
        <h2 class="uic_tit" id="u_story">창업후기 · 전문가 진단 카드 <code>UI.storyCard</code></h2>
        <ul class="card_list uic_story" data-ui="story"></ul>
      </section>

      <section class="uic_sec" aria-labelledby="u_tab">
        <h2 class="uic_tit" id="u_tab">탭 · 빈 목록 <code>Kit.initTabs · Kit.stateMessage</code></h2>
        <div class="tab_list" role="tablist" aria-label="예시 탭">
          <button type="button" role="tab" id="ut1" aria-selected="true" aria-controls="up1">전체</button>
          <button type="button" role="tab" id="ut2" aria-selected="false" aria-controls="up2" tabindex="-1">프랜차이즈</button>
        </div>
        <div id="up1" role="tabpanel" aria-labelledby="ut1" class="mt20" data-ui="empty"></div>
        <div id="up2" role="tabpanel" aria-labelledby="ut2" class="mt20" data-ui="error" hidden></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
