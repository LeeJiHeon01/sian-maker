# DESIGN-sian_17.md — 상권닥터 "이끼색 상권 진찰판"

화면설계서 ver3.0(`doc/sangkwon/`)의 항목 · 순서 · 배치는 그대로 두고, 설계서가 정하지 않은 색 · 글꼴 · 모양만 정한 시안.

## 콘셉트
- 유형: 포털 · 검색형 — 첫 화면의 주인공은 큰 통합 검색과 주간 조회 순위 (설계서: 메인 이미지 자리 삭제, 첫 화면은 통합 검색 한 단)
- 인상: 위는 짙은 이끼색 검색 판, 아래는 따뜻한 흰 바탕(두 톤 나눔). 가격 숫자만 적갈 주황으로 또렷하게 (설계서 v2 `--point` 요청)
- 모티프: 맥박 선 — 심전도처럼 뛰다가 오른쪽에서 매출 그래프처럼 오르는 선 (`img/sian_17/pulse.svg`). 검색 판 아래, 추천 매물 세로 머리, 푸터 오른쪽 끝
- 로고: 설계서의 상권닥터 심볼(`img/sian_17/logo-symbol.png`). 검색 판 오른쪽에 아주 연한 큰 도장으로도 씀

## 토큰 (`css/sian_17/layout.css` :root)
| 이름 | 값 | 쓰임 |
|---|---|---|
| --main_color | #3a5222 (90°) | 버튼 · 선택 탭 · 아이콘 |
| --main_dark / --main_deep | #1f2d12 / #16210c | 검색 판 · 띠 공지 · 푸터 |
| --main_soft / --main_line | #eef1e6 / #c9d2b8 | 최신 매물 띠 · 연한 면 · 테두리 |
| --sub_color | #c2410c | 권리금 · 보증금 · 월세 숫자, 급매, 강조 점 (흰 바탕 대비 5.2:1) |
| --sage | #a9c47f | 어두운 바탕 위 짧은 강조 글자 · 모티프 선 |
| --bg_color | #fafaf6 | 아래쪽 바탕 |
| --tit_font | IBM Plex Sans KR | 제목 · 숫자 |
| --txt_font | Pretendard | 본문 |
| 둥글기 | 3 · 5 · 8px (각짐) + 예시 칩만 알약 | |
| --ease_out | cubic-bezier(.22, 1, .36, 1) | 모든 움직임 |

## 틀
- 헤더: 띠 공지(짙은 이끼) + 컨테이너 폭 한 줄 흰 헤더, 위에 붙어 76 → 60으로 줄어듦. 프랜차이즈만 항목 아래 작은 카드 하위 메뉴(설명 한 줄). 오른쪽 대표 전화(Plex 숫자) · 지도로 찾기(선) · 매물 등록하기(채움)
- 전체 메뉴: 1024 이하 오른쪽 서랍 — 짙은 이끼 머리 + 검색 칸 + 메뉴 + 아래 두 버튼
- 빠른 메뉴: PC 오른쪽 세로 줄(찜 · 최근 본 · TOP), 누르면 왼쪽으로 작은 레이어
- 푸터: 짙은 이끼 판, 위 링크 줄(개인정보처리방침 굵게), 왼쪽 로고 + 아주 큰 대표 전화, 오른쪽 법정 표시 줄 · 네모 SNS, 오른쪽 아래 맥박 선
- 관련기관 띠: 없음 (설계서에 없음)

## 카드 · 부품
- 프랜차이즈 카드(상가모아형): 사진 + 상태 배지 + 네모 찜 → "권" 네모 + 권리금 큰 숫자 → 월 평균매출 · 월순수익 줄 → 제목 2줄 → 인수비용 → 점선 아래 [번호] 시 | 업종
- 부동산 카드: 유형 · 거래(이끼 글자) → 제목 → 가격(숫자만 주황) → 점선 아래 지역 · 면적 · 층(한 줄 말줄임)
- 가로형 카드(`.row`): 사진 왼쪽 40%, 찜이 사진 왼쪽 아래로
- 배지: 거래가능(테두리 + 점) · 급매(주황 채움) · 협의중(먹색 채움) · NEW(주황 테두리) · 신규 창업(이끼 채움)
- 종류 라벨: 프랜차이즈 = 짙은 채움, 부동산 = 테두리 (설계서 S-14 규칙)
- 슬라이드 조작: 번호 01 / 03 + 붙은 네모 세 칸(‹ ❚❚ ›) + 아래 시간이 차오르는 칸(5초)
- 탭: 글자 + 아래 굵은 이끼 선 / 검색 대상 탭은 검색 칸 위에 붙은 폴더 탭

## 메인 섹션 형식 · 깨는 장치
| 섹션 | 형식 | 장치 |
|---|---|---|
| 통합 검색 | 큰 검색 판 | 순위 줄이 판 아래 끝에 반쯤 걸침(겹치기) |
| 매물 내놓기 | 좁은 제목 칸 30% + 두 길 | 비대칭 나눔 |
| 매물 바로가기 | 두 상자 업종 칸 | — |
| 추천 매물 | 균등 카드 두 묶음 | 세로 머리(왼쪽 큰 제목이 따라옴) · 큰 숫자(권리금) |
| 최신 매물 | 대표 하나 + 줄 목록 | 크기 대비 |
| 건물관리 | 배너 | 넓고 좁은 리듬 |
| 창업후기 | 카드 슬라이드 (메인에 하나) | — |

## 서브 틀 (전체 시안)
- 머리: 짙은 이끼 띠에 위치(홈 › 메뉴 › 화면, 세이지 화살표) 위 · 큰 제목 아래 + 오른쪽 아래 맥박 선. 목록 · 지도 화면은 낮은 띠(`.sub_top.slim`, 제목 왼쪽 · 위치 오른쪽)
- 하위 메뉴: 흰 줄에 글자 탭 + 이끼 밑줄(프랜차이즈는 오른쪽에 순위 한 줄), 소개 화면은 화면 안 바로가기
- 조건: 회색 판 안 한 줄 필터 단추(고른 값은 이끼 연한 면) → 작은 레이어(칩 · 범위 슬라이더 · 선택 상자)
- 지도: 시연용 SVG 그림 + 핀(흰 말풍선 · 이끼 묶음 · 짙은 원 시 · 군 · 주황 "여기"), 확대 · 끌기 · 처음 위치
- 폼: 1단 · 3열 격자 · 섹션 위 굵은 먹선, 라디오 · 체크는 칸 모양 단추, 파일은 왼쪽 붙은 이끼 단추 + 사진 5칸, 접수 후 이끼 윗선 완료 상자
- 상세: 왼쪽 사진(썸네일 +N) · 오른쪽 요약(먹선 아래 2열 수치), 아래 본문 + 오른쪽 따라오는 담당자 카드 / 1024 이하 아래 고정 바
- 지도로 찾기: 56 높이 상단 바 · 필터 줄 · 왼쪽 지도 + 오른쪽 목록 400

## 추가한 이름
top_notice · header_in · logo · logo_txt · gnb_list · gnb_item · gnb_link · hd_tel · hd_map · hd_icon · all_dim · all_search · all_list · all_util · quick_wrap · quick_rail · quick_btn · quick_num · qpanel(_top · _body · _note · _empty) · qcard(_txt · _x) · foot_links · foot_in · foot_logo · foot_tel · foot_info · foot_pulse · wait_txt · skip_link · tit_wrap · tab_list · fr_card · re_card · card_img · card_body · card_link · card_meta · card_list · badge_list · fav_btn · kind_lbl · fr_money · fr_won · fr_head · fr_sum · fr_tit · fr_cost · re_kind · re_tit · re_price · re_sep · re_yield · cate_list · cate_tile · cate_ic · cate_name · rank_bar(_lbl · _roll · _no · _name · _move · _date · _ctrl · _stop · _more · _all) · slide_ctrl · slide_num · slide_btns · slide_pager · slide_box · rv_card(_img · _body · _cate · _tit · _who) · mv_* · sell_* · quick_box(_tit · _boxes · _tabs) · rec_* · new_* · bn_* · state_li · txt_point
- 배지 변형: deal · urgent · talk · new · new_open · rec · done / 카드 변형: row / 종류: fr · re
- 서브: sub_top(slim) · sub_tit · location · sub_tab_menu · sub_tab_in · sub_con · sm_tit · sub_sec · filter_wrap · filter_bar · flt_item · flt_btn · flt_val · flt_layer · flt_tit · flt_note · flt_check · flt_reset · flt_sel · flt_search · chip_list · chip · chip_grp(_tit) · range_box · range_track · range_fill · range_scale · range_num · range_note · map_box · map_view · map_layer · map_pin(group · city · here) · map_ctrl · map_legend · map_full · map_link · bbs_top · bbs_opt · sort_sel · sort_txt · more_btn · view_toggle
- 화면: cate_row · brand_* · bs_* · re_* · dt_* · cb_* · pf_* · rc_* · rp_* · agent_* · form_* · loc_* · rule_box · unit_* · photo_slots · slot_main · flow_list · type_cards · direct_* · story_* · step_list · step_ic · way_* · pro_* · ana_box · about_* · faq_* · partner_form · terms_* · sr_* · ms_* · done_* · popup_* · close_btn · s0~s2 · c0~c5
