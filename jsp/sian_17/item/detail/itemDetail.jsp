<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-05 매물 상세: ?kind=fr (프랜차이즈 양도, 기본) · ?kind=new (프랜차이즈 신규 창업) · ?kind=re (부동산)
     ① 요약 · 핵심 수치 → 위치(부동산만) → ② 비용 · 수익 → ③ 매물 정보 · 건물 · 특징 → 연관 매물 → 중개사무소 정보(부동산만)
     PC 오른쪽 담당자 카드(따라옴) · 모바일 아래 고정 바. 본문은 js/sian_17/item/detail/itemDetail.js 가 MOCK.detail 로 그린다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>매물 상세 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/item/detail/itemDetail.js" defer></script>
</head>
<body data-page="detail" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="sub_wrap dt_page" tabindex="-1">
    <div class="sub_top slim">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li><a href="#" data-crumb>프랜차이즈</a></li>
            <li aria-current="page">매물 상세</li>
          </ol>
        </nav>
        <h1 class="sub_tit" data-kind-tit>프랜차이즈 매물</h1>
      </div>
    </div>

    <div class="inner sub_con">
      <%-- ① 요약 · 핵심 수치 --%>
      <section class="dt_head" aria-labelledby="dt_t">
        <div class="dt_gallery">
          <div class="dt_photo">
            <img src="" alt="" width="900" height="675" data-main-photo>
            <span class="dt_photo_cnt txt_num" data-photo-cnt aria-live="polite">1 / 10</span>
          </div>
          <ul class="dt_thumbs" data-thumbs aria-label="사진 고르기"></ul>
        </div>
        <div class="dt_sum">
          <div class="dt_meta">
            <p class="txt_num" data-meta></p>
            <div class="dt_meta_btns">
              <button class="fav_btn dt" type="button" data-fav="" aria-pressed="false" aria-label="찜하기"><i class="bx bx-heart" aria-hidden="true"></i></button>
              <button class="dt_icon_btn" type="button" data-copy-link><i class="bx bx-link" aria-hidden="true"></i>링크 복사</button>
            </div>
          </div>
          <h2 class="dt_tit" id="dt_t"><span data-status></span><span data-title></span></h2>
          <p class="dt_cls" data-cls></p>
          <dl class="dt_key" data-key></dl>
          <p class="dt_basis" data-basis></p>
          <button class="btn btn-line-primary dt_report" type="button" data-modal-open="pop_report"><i class="bx bx-file-find" aria-hidden="true"></i>이 매물 상권리포트 보기</button>
        </div>
      </section>

      <div class="dt_body">
        <div class="dt_main">
          <%-- 인수비용 · 창업비용 구성 막대 (프랜차이즈) --%>
          <section class="dt_sec" aria-labelledby="bar_t" data-fr-only>
            <h3 class="sm_tit" id="bar_t"><span data-bar-name>인수비용</span> 구성</h3>
            <div class="cost_bar" data-bar></div>
          </section>

          <%-- 인수 정보 ('양도'만) --%>
          <section class="dt_sec" aria-labelledby="take_t" data-transfer-only>
            <h3 class="sm_tit" id="take_t">인수 정보</h3>
            <dl class="dt_pairs" data-take></dl>
          </section>

          <%-- 위치 (부동산만, 동 단위) --%>
          <section class="dt_sec" aria-labelledby="loc_t" data-re-only>
            <div class="dt_sec_top">
              <h3 class="sm_tit" id="loc_t">위치</h3>
              <button class="btn btn-line-dark sm" type="button" data-copy-addr><i class="bx bx-copy" aria-hidden="true"></i>주소 복사</button>
            </div>
            <p class="dt_place" data-place></p>
            <div class="map_box dt_map" data-map>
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
              <p class="map_legend"><span>대략 위치 — 동 단위로만 보입니다</span></p>
            </div>
          </section>

          <%-- ② 비용 · 수익 --%>
          <section class="dt_sec" aria-labelledby="cost_t">
            <h3 class="sm_tit" id="cost_t" data-cost-tit>수익 · 경비</h3>
            <div data-cost></div>
          </section>

          <%-- ③ 매물 정보 (필수 표시 항목) --%>
          <section class="dt_sec" aria-labelledby="info_t">
            <h3 class="sm_tit" id="info_t">매물 정보</h3>
            <dl class="dt_info" data-info></dl>
          </section>

          <section class="dt_sec" aria-labelledby="fact_t">
            <h3 class="sm_tit" id="fact_t">매물 · 건물 정보</h3>
            <ul class="dt_facts" data-facts></ul>
            <div class="dt_building" data-re-only>
              <p class="dt_sub_tit">건물 정보 <small>건축물대장 기준 · 자동 불러오기</small></p>
              <dl class="dt_pairs" data-building></dl>
              <p class="dt_src">출처: 건축물대장(공공데이터포털)</p>
            </div>
          </section>

          <section class="dt_sec" aria-labelledby="feat_t">
            <h3 class="sm_tit" id="feat_t">핵심 특징</h3>
            <ul class="dt_feats" data-feats></ul>
            <p class="dt_desc" data-desc></p>
          </section>

          <%-- 연관 매물: 같은 업종(유형) · 같은 지역 각 최대 4건 --%>
          <section class="dt_sec" aria-labelledby="rel_t">
            <h3 class="sm_tit" id="rel_t">연관 매물</h3>
            <div class="tab_list" role="tablist" aria-label="연관 매물 종류">
              <button type="button" role="tab" id="rt_a" aria-selected="true" aria-controls="rel_panel" data-rel="a"></button>
              <button type="button" role="tab" id="rt_b" aria-selected="false" aria-controls="rel_panel" data-rel="b" tabindex="-1"></button>
            </div>
            <div id="rel_panel" role="tabpanel" aria-labelledby="rt_a">
              <ul class="card_list rel_list" data-rel-list></ul>
            </div>
            <p class="dt_src">자동 연결: 같은 업종 · 같은 지역 매물을 먼저 채우고, 부족하면 다른 매물로 채운다.</p>
          </section>

          <%-- 중개사무소 정보 (부동산만, 맨 아래) --%>
          <section class="dt_sec dt_broker" aria-labelledby="broker_t" data-re-only>
            <h3 class="sm_tit" id="broker_t">중개사무소 정보</h3>
            <dl class="dt_pairs">
              <div><dt>소속 공인중개사</dt><dd><em class="wait_txt">회신 대기</em></dd></div>
              <div><dt>중개사무소 등록번호</dt><dd><em class="wait_txt">회신 대기</em></dd></div>
            </dl>
          </section>
        </div>

        <%-- 담당자 카드 (PC 오른쪽에서 따라옴) --%>
        <section class="dt_side" aria-labelledby="agent_t">
          <div class="agent_card">
            <p class="agent_lbl" data-agent-role>담당자</p>
            <div class="agent_who">
              <span class="agent_pic" aria-hidden="true"><i class="bx bx-user" aria-hidden="true"></i></span>
              <div>
                <h3 class="agent_name" id="agent_t" data-agent-name>홍길동 팀장</h3>
                <a class="agent_tel txt_num" href="tel:010-0000-0000" data-agent-tel>010-0000-0000</a>
                <p class="agent_mail">담당자 이메일 주소 <em class="wait_txt">회신 대기</em></p>
              </div>
            </div>
            <a class="btn btn-primary lg agent_go" href="#" data-diag><i class="bx bx-pulse" aria-hidden="true"></i>이 매물, 전문가에게 진단받기</a>
            <p class="agent_note">상권 진단 신청으로 이동하며 매물번호가 자동으로 입력됩니다.</p>
          </div>
        </section>
      </div>
    </div>

    <%-- 모바일 아래 고정 바 --%>
    <div class="dt_mbar">
      <a class="btn btn-line-dark" href="tel:010-0000-0000" data-agent-tel><i class="bx bx-phone" aria-hidden="true"></i>전화 상담</a>
      <a class="btn btn-line-dark" href="#" data-wait><i class="bx bx-message-dots" aria-hidden="true"></i>문자 상담</a>
      <a class="btn btn-primary" href="#" data-diag>진단 신청</a>
    </div>
  </main>

  <%-- 상권리포트 창: 첫 장만 미리 보기 --%>
  <div class="popup_wrap" id="pop_report" role="dialog" aria-modal="true" aria-labelledby="pop_report_t" data-state="closed" hidden>
    <div class="popup_box">
      <div class="popup_header">
        <h2 class="popup_tit" id="pop_report_t">상권리포트 · <span data-report-id>A9</span></h2>
        <button class="close_btn" type="button" data-modal-close aria-label="상권리포트 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
      </div>
      <div class="popup_body">
        <p class="rp_sub" data-report-tit></p>
        <div class="rp_page">
          <p class="rp_no txt_num">1 / N</p>
          <h3 class="rp_tit">1. 상권 개요 — 수성구 범어동 일대</h3>
          <ul class="rp_charts">
            <li><span class="rp_lbl">유동인구</span><span class="rp_bars" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i></span></li>
            <li><span class="rp_lbl">업종 구성</span><span class="rp_donut" aria-hidden="true"></span></li>
            <li><span class="rp_lbl">매출 추이</span><span class="rp_line" aria-hidden="true"></span></li>
          </ul>
          <p class="dt_src">리포트 항목(유동인구 · 업종 구성 · 매출 추이 등)은 예시 — 실제 구성은 협의</p>
        </div>
        <div class="rp_lock">
          <p><i class="bx bx-lock-alt" aria-hidden="true"></i>첫 장만 미리 볼 수 있습니다. 다음 장부터는 상담 후 제공됩니다.</p>
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_17/consult/apply/consultForm.jsp?type=diag" data-diag>상담문의</a>
        </div>
      </div>
    </div>
  </div>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
