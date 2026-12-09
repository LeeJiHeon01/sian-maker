<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-12 상권닥터 소개 · FAQ · 제휴 · 약관 — 푸터 링크가 이 화면의 각 위치(#faq #partner #terms #privacy)로 내려온다
     "회신 대기"는 화면설계서 표기 그대로 (일하는 방식 6단계 · 약관 본문) --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>상권닥터 소개 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/about/intro/about.js" defer></script>
</head>
<body data-page="about" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">상권닥터 소개</li>
          </ol>
        </nav>
        <h1 class="sub_tit">상권닥터 소개</h1>
      </div>
    </div>
    <div class="sub_tab_menu">
      <div class="inner sub_tab_in">
        <nav aria-label="이 화면 바로가기">
          <ul class="anchor_menu">
            <li><a href="#intro" aria-current="true">회사 소개</a></li>
            <li><a href="#faq">자주 묻는 질문</a></li>
            <li><a href="#partner">제휴 · 광고 문의</a></li>
            <li><a href="#terms">이용약관</a></li>
            <li><a href="#privacy">개인정보처리방침</a></li>
          </ul>
        </nav>
      </div>
    </div>

    <div class="inner sub_con">
      <%-- 1 회사 개요 --%>
      <section class="about_intro" id="intro" aria-labelledby="intro_t">
        <div class="ai_txt">
          <h2 class="ai_tit" id="intro_t">상권닥터</h2>
          <p>상권닥터는 대구 · 경북의 프랜차이즈 양도 · 양수와 상가 · 사무실 · 주거 매물을 중개하는 상권 전문 서비스입니다. 매물마다 권리금과 실제 매출, 주변 상권 자료를 확인해 인수할 사람이 숫자로 판단할 수 있게 돕습니다.</p>
          <p class="form_exp">회사 소개 문구 — 기존 사이트 문구를 옮겨 씀</p>
        </div>
        <div class="ai_img"><img src="${pageContext.request.contextPath}/img/store/office-2.jpg" alt="상권닥터 상담실" width="900" height="600"></div>
      </section>

      <%-- 2 일하는 방식 6단계 --%>
      <section class="sub_sec" aria-labelledby="way_t">
        <h2 class="sm_tit" id="way_t">일하는 방식 <small class="txt_gray">6단계</small></h2>
        <ol class="way_list">
          <li><span class="way_no txt_num">01</span><em class="wait_txt">회신 대기</em></li>
          <li><span class="way_no txt_num">02</span><em class="wait_txt">회신 대기</em></li>
          <li><span class="way_no txt_num">03</span><em class="wait_txt">회신 대기</em></li>
          <li><span class="way_no txt_num">04</span><em class="wait_txt">회신 대기</em></li>
          <li><span class="way_no txt_num">05</span><em class="wait_txt">회신 대기</em></li>
          <li><span class="way_no txt_num">06</span><em class="wait_txt">회신 대기</em></li>
        </ol>
        <p class="form_exp">각 단계의 제목과 설명은 상권닥터 회신을 받아 채움</p>
      </section>

      <div class="about_two">
        <%-- 3 전문가 소개 --%>
        <section class="sub_sec" aria-labelledby="pro_t">
          <h2 class="sm_tit" id="pro_t">전문가 소개</h2>
          <ul class="pro_list">
            <li><span class="pro_pic" aria-hidden="true"><i class="bx bx-user" aria-hidden="true"></i></span><b>홍길동</b><span>팀장</span></li>
          </ul>
          <p class="form_exp">관리자 담당자 관리의 사진 · 이름 · 직책을 그대로 보여 줌</p>
        </section>
        <%-- 5 상권분석 (기존 메뉴 유지 / 삭제 결정) --%>
        <section class="sub_sec" aria-labelledby="ana_t">
          <h2 class="sm_tit" id="ana_t">상권분석 <small class="txt_gray">기존 메뉴</small></h2>
          <p class="ana_box"><i class="bx bx-line-chart" aria-hidden="true"></i>기존 사이트의 상권분석 메뉴를 유지할지, 삭제할지 정합니다. 유지하면 이 자리에 연결합니다.</p>
        </section>
      </div>

      <%-- 4 오시는 길 --%>
      <section class="sub_sec" aria-labelledby="map_t">
        <h2 class="sm_tit" id="map_t">오시는 길</h2>
        <div class="map_box about_map" data-map>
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
        <dl class="dt_pairs map_info">
          <div><dt>주소</dt><dd>대구광역시 중구 동성로 XXX (임시값)</dd></div>
          <div><dt>대표전화</dt><dd><a href="tel:053-269-5699" class="txt_num">053-269-5699</a></dd></div>
        </dl>
      </section>

      <%-- 6~8 자주 묻는 질문 --%>
      <section class="sub_sec" id="faq" aria-labelledby="faq_t">
        <h2 class="sm_tit" id="faq_t">자주 묻는 질문</h2>
        <div class="faq_top">
          <div class="tab_list" role="tablist" aria-label="분야">
            <button type="button" role="tab" id="fa_fr" aria-selected="true" aria-controls="faq_panel" data-area="fr">프랜차이즈</button>
            <button type="button" role="tab" id="fa_re" aria-selected="false" aria-controls="faq_panel" data-area="re" tabindex="-1">부동산</button>
          </div>
          <div class="chip_list" data-topic aria-label="주제" role="group">
            <button class="chip" type="button" aria-pressed="true" data-val="all">전체</button>
            <button class="chip" type="button" aria-pressed="false" data-val="reg">매물 등록</button>
            <button class="chip" type="button" aria-pressed="false" data-val="deal">거래 절차</button>
            <button class="chip" type="button" aria-pressed="false" data-val="cost">비용</button>
            <button class="chip" type="button" aria-pressed="false" data-val="talk">상담</button>
          </div>
        </div>
        <div id="faq_panel" role="tabpanel" aria-labelledby="fa_fr">
          <ul class="faq_list" data-faq></ul>
        </div>
      </section>

      <%-- 9~11 제휴 · 광고 문의 --%>
      <section class="sub_sec" id="partner" aria-labelledby="partner_t">
        <h2 class="sm_tit" id="partner_t">제휴 · 광고 문의</h2>
        <form class="partner_form" id="pt_form" novalidate>
          <fieldset class="form_group">
            <legend class="form_label">문의 구분</legend>
            <div class="opt_list">
              <span class="designRadio"><input type="radio" id="pt_co" name="ptype" value="co" checked><label for="pt_co">제휴 문의</label></span>
              <span class="designRadio"><input type="radio" id="pt_ad" name="ptype" value="ad"><label for="pt_ad">배너광고 문의</label></span>
            </div>
          </fieldset>
          <div class="form_row mt20">
            <div class="form_group"><label class="form_label" for="pt_corp">회사명</label><input id="pt_corp" type="text" maxlength="30" placeholder="예: OO프랜차이즈 본부"></div>
            <div class="form_group"><label class="form_label" for="pt_name">담당자</label><input id="pt_name" type="text" maxlength="20"></div>
            <div class="form_group"><label class="form_label" for="pt_tel">연락처 <span class="marking"></span></label><input id="pt_tel" type="tel" required data-check="phone" placeholder="010-0000-0000"></div>
            <div class="form_group wide"><label class="form_label" for="pt_msg">문의 내용</label><textarea id="pt_msg" rows="4" maxlength="500" placeholder="예: 가맹점 모집 배너 광고 문의" data-count="pt_cnt"></textarea><p class="form_exp tar" id="pt_cnt">0 / 500</p></div>
          </div>
          <div class="agree_box mt20">
            <span class="designChk plain"><input type="checkbox" id="pt_agree" required data-label="개인정보 수집 · 이용"><label for="pt_agree">개인정보 수집 · 이용에 동의합니다 <span class="marking"></span></label></span>
          </div>
          <div class="btn_submit"><button class="btn btn-primary lg" type="submit">문의 보내기</button></div>
        </form>
        <div class="done_box" data-done hidden tabindex="-1">
          <i class="bx bx-check-circle" aria-hidden="true"></i>
          <p class="done_tit">문의가 접수되었습니다</p>
          <p class="done_txt">담당자가 확인한 뒤 남기신 연락처로 연락드립니다.</p>
        </div>
      </section>

      <%-- 12 · 13 약관 --%>
      <div class="terms_two">
        <section class="sub_sec terms_box" id="terms" aria-labelledby="terms_t">
          <h2 class="sm_tit" id="terms_t">이용약관</h2>
          <p class="terms_body"><em class="wait_txt">본문 회신 대기</em> — 기존 사용 / 새로 작성 결정 필요</p>
          <p class="form_exp">시행일: 오픈일 기준</p>
        </section>
        <section class="sub_sec terms_box" id="privacy" aria-labelledby="privacy_t">
          <h2 class="sm_tit" id="privacy_t">개인정보처리방침</h2>
          <p class="terms_body"><em class="wait_txt">본문 회신 대기</em> — 기존 사용 / 새로 작성 결정 필요</p>
          <p class="form_exp">시행일: 오픈일 기준</p>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
