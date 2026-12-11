# DESIGN — 시안 3 「차양 아래 골목」

## 콘셉트

- 사이트: 다온시 소상공인 · 상권지원센터 (가상, 사이트 2).
- 유형: 지도 · 공간형. 첫 화면 주인공은 골목 가게 지도(업종 칩으로 거르기, 핀을 누르면 가게 카드가 바뀜).
- 인상: 위 진한 초록 / 아래 흰 두 톤, 직각(0~2px), 가게 차양 줄무늬(주황 · 흰) 띠, 넓은 고딕 제목.
- 제목 글꼴: G마켓 산스 Bold · Medium (무료 · 상업 이용 가능, `layout.css` @font-face). 본문 Pretendard.
- 모티프: 가게 차양 줄무늬 (`--stripe` 토큰 · 로고 `img/sian_3/logo_mark.svg` · 헤더 아래 · 전체 메뉴 · 푸터 위 · 섹션 머리글 앞).
- 사진: Unsplash 무료 11장. 실제 상호 · 상표가 크게 보이는 3장은 받은 뒤 바꿨다.

## 완성도 하한 대조 (SKILL 8-7)

| 기준 | 하한 | 시안 3 |
|---|---|---|
| 사진 칸 | 4곳 이상 | 가게 카드 · 정책자금 4 · 골목 3 · 성공 가게 3 |
| 진한 대표색 띠 | 1개 이상 | 비주얼 위쪽 · 교육 · 컨설팅 타임라인 (#0A2B20) |
| 채운 강조 판 | 1개 이상 | 1:1 상담 예약 판 (#15694B) |
| 메인 섹션 | 7개 이상 | 7개 (비주얼 · 바로가기 · 관련기관 제외) |

## 토큰 (`css/sian_3/layout.css`)

| 토큰 | 값 | 비고 |
|---|---|---|
| `--main_color` | #15694B (초록, 159°) | 흰 바탕 6.66:1 |
| `--sub_color` | #F2994A (주황, 28°) | 면 · 점 · 줄무늬에만. 위 글자는 `--tit_color` |
| 글자 4단계 | #111A16 · #28342E · #46524C · #65716B | 흰 바탕 17.8 · 13.0 · 8.2 · 5.3 |
| 어두운 면 2단계 | #F3F8F5 · #A6BDB2 | #0A2B20 위 12 이상 · 6 이상 |
| 둥글기 | 모두 2px | 직각 |

## 틀

- 헤더: 양끝까지 한 줄(로고 · 주 메뉴 · 가게 찾기 · 전체 메뉴), 붙어 따라오며 아래 초록 선이 읽은 만큼 차오름.
- 하위 메뉴: 메가 메뉴 — 어느 메뉴에 올려도 모든 하위 메뉴가 한 판에 열리고, 올린 메뉴 열만 연한 면으로 강조. 위에 줄무늬.
- 전체 메뉴: 전체 화면 진한 초록 사이트맵 (3열, 번호 01~06).
- 관련기관: 가상 기관 로고(`img/sian_3/org/`)를 같은 크기 흰 칸(216×88, 휴대폰 168×72)에 담아 한 줄로 흐르는 띠. 위 2px 진한 선 + 칸 사이 옅은 선, 제목 앞 주황 줄무늬, 오른쪽 네모 "흐름 멈춤" 토글 버튼(눌리면 진하게 채움). 마우스 · 포커스가 들어가면 멈추고, 동작 줄이기면 흐름 대신 옆으로 밀어 보기. 클래스: `link_head` · `roll_stop` · `roll_view` · `roll_track` · `roll_list` (동작은 `ui.js` `initRoll` — 기관 수와 상관없이 화면 폭만큼 목록 복제). 푸터: 흰 바탕 사이트맵 열 + 대표 전화. 맨 위로: 초록 네모 + TOP.
- 버튼: 직각, 글자 칸 + 오른쪽 화살표 칸. 배지: 왼쪽 색 막대가 붙은 꼬리표.

## 서브 틀 (A형)

- 진한 초록(#0A2B20) 판 가운데: 메뉴 이름(양옆 주황 짧은 막대) · 큰 제목(G마켓) · 한 줄 설명 · 현재 위치(`/` 구분).
- 그 아래 차양 줄무늬 띠 + 흰 글자 탭(같은 메뉴 하위, 현재 항목 아래 초록 4px 막대, 올리면 막대가 40%만 나옴). 오른쪽에 인쇄 · 주소 복사(1024 이하에서 숨김).
- 시안 1(C형) · 시안 2(B형, 사진 배너 + 알약 띠)와 다름.
- 게시판 모양: 목록 윗선 3px 검정, 줄에 올리면 왼쪽 주황 막대가 자람, 고른 칩 · 쪽 번호 · 고른 칸은 진한 초록 + 아래 주황 선, 창 · 회원 판 · 내 정보 위에 줄무늬.

## 메인 섹션

| 순서 | 섹션 | 형식 | 장치 |
|---|---|---|---|
| 1 | 비주얼 | 왼쪽 글 + 검색 + 업종 칩, 오른쪽 가게 지도 | 지도 밖으로 걸친 가게 카드 |
| 2 | 바로가기 | 칸 나눈 띠 5칸 (번호) | 두 톤 경계에 걸침 |
| 3 | 지원사업 | 표 · 현황판 (큰 D-day) | 큰 숫자 |
| 4 | 정책자금 | 목록 + 미리보기 (세로 탭 + 사진 판) | 비대칭 나눔 |
| 5 | 골목 이야기 | 지그재그 3줄 | 좌우 엇갈림 |
| 6 | 교육 · 컨설팅 | 가로 타임라인 (진한 띠) | |
| 7 | 성공 가게 | 크기 섞인 사진 모자이크 (1 + 2) | 크기 대비 |
| 8 | 상담 예약 | 채운 판 + 이번 주 빈 시간표 | |
| 9 | 알림 | 3단 목록 (공지 · 자료 · 자주 묻는 질문) | |

- 카드 슬라이드 0개 (Swiper를 걸지 않음).

## 추가한 클래스 이름

- 틀: `header_row` · `read_bar` · `find_btn` · `mega_menu` · `mega_col` · `foot_map` · `foot_info` · `foot_cols` · `foot_bottom`
- 공통: `btn_arw` · `btn-light` · `sec_head` · `sec_eyebrow`
- 메인: `visual_board` · `visual_txt` · `visual_tit` · `visual_exp` · `visual_search` · `map_chips` · `map_chip` · `visual_map` · `map_board` · `map_road`(`r1` · `r2` · `r3`) · `map_river` · `map_area`(`a1` · `a2` · `a3`) · `map_pins` · `map_pin` · `map_dot` · `shop_card` · `shop_img` · `shop_body` · `quick_list` · `biz_wrap` · `biz_tb` · `biz_dday` · `closed` · `fund_con` · `fund_tabs` · `fund_no` · `fund_name` · `fund_panels` · `fund_panel` · `fund_img` · `fund_info` · `alley_list` · `alley_img` · `alley_txt` · `alley_no` · `edu_line` · `edu_dot` · `edu_date` · `edu_who` · `story_mosaic` · `story_big` · `story_side` · `story_tile` · `story_who` · `consult_board` · `consult_txt` · `slot_card` · `slot_list` · `slot_day` · `slot_btn`(`off`) · `board_cols` · `board_list`

- 서브: `sub_tab_menu` · `stat_list` · `bar_list` · `bar` · `map_page` · `shop_list` · `shop_row` · `shop_thumb` · `finder_ask` · `info_photo` · `view_photo` · `quote_box` · `greet_con` · `greet_sign` · `num_list` · `flow_list` · `history_tab` · `map_box` · `map_label` · `addr_bar` · `twin_con` · `file_type` (나머지 게시판 · 회원 이름은 시안 1 · 2와 같음)

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
