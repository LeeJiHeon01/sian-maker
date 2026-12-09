<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_3/include/head.jsp" %>
  <title>한빛AX혁신센터 | 제조 AI 전환 지원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_3/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_3/include/header.jsp" %>

  <main id="main">
    <%-- 1. 벤토 히어로: 소개 + 접수중 카운트다운 + 데이터 추이 + 정확도 링 + 참여기업 점 + 산업 흐름 띠 --%>
    <section class="bento" aria-labelledby="hero-title">
      <div class="inner bnt_grid">
        <div class="bnt_row">
        <div class="tile tile_intr" data-reveal>
          <p class="tile_lbl txt_mono">AX PLATFORM · HANBIT</p>
          <h1 class="itr_tit" id="hero-title">제조 현장에 AI를,<br><mark>필요한 만큼만.</mark></h1>
          <p class="itr_desc">데이터 수집부터 모델 도입, 현장 실증까지. 회사 상황에 맞는 단계만 골라 지원받으세요.</p>
          <form class="itr_srch" id="hero-search" role="search">
            <label class="blind" for="search-q">사업 · 데이터셋 검색</label>
            <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
            <input id="search-q" type="search" placeholder="예: 용접 검사, 수요 예측, 라벨링 바우처" autocomplete="off">
            <button type="submit">검색</button>
          </form>
        </div>

        <div class="bnt_side">
        <a class="tile tile_pt" href="#notice" data-reveal data-reveal-delay="1">
          <p class="tile_lbl txt_mono">NOW OPEN</p>
          <p class="pt_cnt"><b class="txt_mono" data-open-count>0</b>건 접수 중</p>
          <p class="pt_next"><span class="pt_lbl">가장 빠른 마감</span><span class="pt_tit" data-next-title></span></p>
          <p class="pt_time txt_mono" data-countdown aria-live="off">D-0 00:00:00</p>
          <span class="tile_go" aria-hidden="true"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
        </a>

        <div class="bnt_pair">
        <div class="tile tile_dark" data-reveal data-reveal-delay="2">
          <p class="tile_lbl txt_mono">DATASETS</p>
          <p class="dark_num"><b class="txt_mono" data-metric="datasets">0</b><span>건 공개</span></p>
          <svg class="spark" viewBox="0 0 220 70" preserveAspectRatio="none" aria-hidden="true">
            <path class="spk_area" data-spark-area d=""/>
            <path class="spk_line" data-spark-line d=""/>
          </svg>
          <p class="dark_dlt txt_mono">▲ 12.4% <span>지난달 대비 다운로드</span></p>
        </div>

        <div class="tile tile_ring" data-reveal data-reveal-delay="3">
          <div class="ring" data-ring aria-hidden="true"><span class="txt_mono" data-ring-value>0</span></div>
          <p class="ring_lbl">검증 모델<br>평균 정확도</p>
          <p class="blind">검증 모델 평균 정확도 97퍼센트</p>
        </div>

        </div>
        </div>
        </div>
        <div class="bnt_row">
        <div class="tile tile_dots" data-reveal data-reveal-delay="1">
          <p class="tile_lbl txt_mono">COMPANIES</p>
          <p class="dots_num"><b class="txt_mono" data-metric="companies">0</b>개 기업이 함께해요</p>
          <div class="dots" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
        </div>

        <div class="tile tile_flow" data-reveal data-reveal-delay="2">
          <div class="flow" aria-label="지원 산업 분야">
            <ul class="flow_trk" data-flow>
              <li>자동차 부품</li><li>철강 · 금속</li><li>지능형 기계</li><li>화학 소재</li><li>섬유 · 의류</li><li>조선 · 해양</li><li>에너지 · 설비</li><li>식품 가공</li>
            </ul>
          </div>
          <button class="flow_tgl" type="button" data-flow-toggle aria-label="흐르는 산업 목록 멈춤">
            <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
            <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
          </button>
        </div>
        </div>
      </div>
    </section>

    <%-- 2. 맞춤 지원사업 찾기 (단계 고르기 → 추천 사업) --%>
    <section class="sec fnd" id="finder" aria-labelledby="finder-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <p class="sec_no txt_mono">01 — FIND</p>
          <h2 class="sec_tit" id="finder-title">우리 회사는 지금 어디쯤인가요?</h2>
          <p class="sec_desc">단계를 고르면 지금 신청할 수 있는 지원사업만 골라 드려요.</p>
        </div>
        <div class="stgs" role="radiogroup" aria-label="AI 도입 단계" data-reveal data-reveal-delay="1">
          <span class="stgs_rail" aria-hidden="true"><span data-stage-rail></span></span>
            <button class="stg" type="button" role="radio" aria-checked="false" data-stage="none" tabindex="-1">
              <span class="stg_no txt_mono">01</span>
              <span class="stg_tit">데이터가 아직 없어요</span>
              <span class="stg_sub">수집부터 시작</span>
            </button>
            <button class="stg" type="button" role="radio" aria-checked="true" data-stage="raw">
              <span class="stg_no txt_mono">02</span>
              <span class="stg_tit">데이터는 있는데 못 써요</span>
              <span class="stg_sub">정리 · 분석이 필요</span>
            </button>
            <button class="stg" type="button" role="radio" aria-checked="false" data-stage="model" tabindex="-1">
              <span class="stg_no txt_mono">03</span>
              <span class="stg_tit">AI 모델을 들이고 싶어요</span>
              <span class="stg_sub">개발 · 도입</span>
            </button>
            <button class="stg" type="button" role="radio" aria-checked="false" data-stage="field" tabindex="-1">
              <span class="stg_no txt_mono">04</span>
              <span class="stg_tit">현장에서 검증하고 싶어요</span>
              <span class="stg_sub">실증 · 확산</span>
            </button>
        </div>
        <div class="fnd_res" aria-live="polite">
          <p class="fnd_cnt"><b class="txt_mono" data-program-count>0</b>개 사업을 추천해요</p>
          <ul class="programs" data-programs></ul>
        </div>
      </div>
    </section>

    <%-- 3. 사업공고 (정렬 · 상태 필터 · 목록형) --%>
    <section class="sec ntc" id="notice" aria-labelledby="notice-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_no txt_mono">02 — APPLY</p>
            <h2 class="sec_tit" id="notice-title">사업공고</h2>
          </div>
          <div class="ntc_tools">
            <div class="seg" role="group" aria-label="정렬">
              <button type="button" data-sort="deadline" aria-pressed="true">마감 임박순</button>
              <button type="button" data-sort="latest" aria-pressed="false">최신순</button>
            </div>
            <div class="chips" role="group" aria-label="상태">
              <button type="button" data-filter="all" aria-pressed="true">전체</button>
              <button type="button" data-filter="open" aria-pressed="false">접수중</button>
              <button type="button" data-filter="closing" aria-pressed="false">마감임박</button>
              <button type="button" data-filter="closed" aria-pressed="false">마감</button>
            </div>
          </div>
        </div>
        <%-- 표 데이터는 table. 좁은 화면에서 display를 바꾸므로 role을 함께 적어 표 의미를 유지한다 --%>
        <table class="nl" role="table" data-reveal data-reveal-delay="1">
          <caption class="blind">지원사업 공고 목록: 상태, 공고명, 주관 기관, 접수 기간, 남은 기간</caption>
          <thead role="rowgroup"><tr role="row"><th scope="col" role="columnheader">상태</th><th scope="col" role="columnheader">공고명</th><th scope="col" role="columnheader">주관</th><th scope="col" role="columnheader">접수기간</th><th scope="col" role="columnheader">남은 기간</th></tr></thead>
          <tbody class="nl_rows" role="rowgroup" data-notices aria-busy="true"></tbody>
        </table>
      </div>
    </section>

    <%-- 4. 데이터셋 카탈로그 (산업 필터) --%>
    <section class="sec datasets" id="datasets" aria-labelledby="datasets-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_no txt_mono">03 — DATA</p>
            <h2 class="sec_tit" id="datasets-title">데이터셋 카탈로그</h2>
          </div>
          <a class="link_more" href="#" data-soon>전체 1,248건 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <div class="chips chips_wr" role="group" aria-label="산업 분야" data-industries data-reveal></div>
        <ul class="dg" data-datasets aria-live="polite" aria-busy="true"></ul>
      </div>
    </section>

    <%-- 5. 도입 기업 이야기 (검정 띠, 한 장씩 슬라이드) --%>
    <section class="sec stories on_dark" id="stories" aria-labelledby="stories-title">
      <div class="inner">
        <div class="sec_head sec_row" data-reveal>
          <div>
            <p class="sec_no txt_mono">04 — STORIES</p>
            <h2 class="sec_tit" id="stories-title">먼저 도입한 기업들의 이야기</h2>
          </div>
          <div class="sl_ctrl" data-target="story-rail">
            <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
            <button class="rnd_btn rnd_dark" type="button" data-prev aria-label="이전 이야기"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="rnd_btn rnd_dark" type="button" data-next aria-label="다음 이야기"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </div>
        <div data-reveal data-reveal-delay="1">
          <div class="slider" id="story-rail" data-list="stories" aria-label="도입 기업 이야기" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 6. 상담 띠 --%>
    <section class="cs" aria-labelledby="consult-title">
      <div class="inner cs_in" data-reveal>
        <div>
          <h2 class="cs_tit" id="consult-title">어디서부터 시작할지 모르겠다면</h2>
          <p class="cs_desc">AX 전문위원이 공장을 직접 보고, 48시간 안에 맞는 사업을 정리해 드립니다.</p>
        </div>
        <a class="btn_pill" href="#" data-soon>무료 진단 신청 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_3/include/footer.jsp" %>

</body>
</html>
