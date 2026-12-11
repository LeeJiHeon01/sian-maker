# DESIGN — 시안 2 「사진 학습관」

## 콘셉트

- 유형: 생활 · 사진형. 첫 화면 주인공은 큰 사진 판(강좌 · 공간 · 동아리 탭으로 바뀜)과 사진 위에 걸친 캡션 카드.
- 인상: 순백 바탕, 둥근 판(16~24px), 알약 버튼 + 오른쪽 화살표 원, 진한 남색 띠와 겨자색 강조 면.
- 제목 글꼴: Pretendard 800 (자간 -0.035em). 본문 Pretendard.
- 모티프: 아치형 문(로고 표지 `img/sian_2/logo_mark.svg`), 채운 판 모서리의 겨자색 원 테.
- 사진: Unsplash 무료 사진 20장 (`img/SOURCES.md`). 유료(Unsplash+) 제외, 실제 간판 · 외국 건물이 크게 보이는 사진 2장은 받은 뒤 빼고 약도로 대신했다.

## 완성도 하한 대조 (SKILL 8-7)

| 기준 | 하한 | 시안 2 |
|---|---|---|
| 사진 칸 | 4곳 이상 | 비주얼 3 · 강좌 카드 6 · 공간 3 · 동아리 5 · 소식 3 = 20장 |
| 진한 대표색 띠 | 1개 이상 | 원데이 특강 (#101C33 전체 폭) |
| 채운 강조 판 | 1개 이상 | 수강 신청 D-27 판 (#1F3F7A) · 바로가기 첫 칸 |
| 메인 섹션 | 7개 이상 | 8개 (비주얼 · 바로가기 · 관련기관 제외) |
| 바탕 톤 | 2가지 이상 번갈아 | 흰 → 연한 회청(바로가기 · 강좌) → 흰 → 진한 띠 → 흰 → 연한(동아리) → 흰 → 연한(알림) → 흰 → 진한 푸터 |

## 토큰 (`css/sian_2/layout.css`)

| 토큰 | 값 | 대비 (흰 바탕) |
|---|---|---|
| `--main_color` | #1F3F7A (남색, 219°) | 10.24:1 |
| `--sub_color` | #E3A72F (겨자, 40°) — 면에만, 위 글자는 `--tit_color` 8.3:1 | 2.14:1 (글자 금지) |
| `--tit_color` · `--txt_strong` · `--txt_color` · `--txt_mute` | #121826 · #2B3446 · #4A5466 · #626C7E | 17.73 · 12.48 · 7.63 · 5.30 |
| `--txt_inv` · `--txt_inv_mute` | #F5F7FB · #A3AEC2 | #101C33 위 15.84 · 7.60 |
| `--radius_sm/md/lg` | 8 · 16 · 24px | |

## 여백 · 균형 (SKILL 8-7-5)

| 자리 | 토큰 | 1440 값 |
|---|---|---|
| 카드 · 칸 사이 | `--gap_card` | 32px (좁은 화면 16px) |
| 카드 안쪽 | `--pad_card` | 28px |
| 섹션 머리 → 내용 | `--head_gap` | 46px |
| 두 단 사이 | `--col_gap` | 72px |
| 섹션 위아래 | `--section_gap` | 108px |
| 목록 한 줄 위아래 | | 20 ~ 28px |

- 비주얼 글 46% : 사진 54%, 사진 쪽에 캡션 카드를 걸쳐 무게를 나눔.
- 원데이 띠: 왼쪽 머리 30%(따라 붙음) : 오른쪽 큰 날짜 줄.
- 알림: 탭 목록(흰 판) : 채운 판 34%, 두 판의 위아래 선을 맞춤.

## 틀

- 헤더: 진한 남색 유틸 줄(운영 시간 · 로그인) + 흰 주 메뉴 줄. 스크롤하면 유틸 줄은 올라가 사라지고 주 메뉴 줄만 붙어 따라오며 그림자가 생김.
- 하위 메뉴: 메뉴 항목 아래 작은 카드(설명 한 줄 + 링크 목록), 위에서 살짝 커지며 나타남.
- 전체 메뉴: 오른쪽 서랍(폭 440), 메뉴마다 알약 링크.
- 관련기관: 알약 링크가 흐르는 띠 + 정지 버튼(`aria-pressed`), 마우스 · 포커스 때 멈춤.
- 푸터: 진한 남색, 큰 대표 전화 + 문의 전화 3개 + 링크(개인정보처리방침 겨자색).
- 맨 위로: 남색 원.
- 호버 방식(통일): 화살표 원이 4px 옮겨 감, 사진은 1.03배.

## 서브 틀 (`css/sian_2/sub.css`, `tools/build_sian_2.py`)

- `references/layouts.md` 3장 B형(왼쪽 제목 + 이동 띠)을 바탕으로: 연한 회청 면 위 왼쪽에 위치 줄 · 메뉴 이름(겨자 점) · 큰 제목 · 한 줄 설명, 오른쪽에 메뉴 사진 배너(위쪽만 둥근 판). 아래 남색 알약 띠에 홈 원 · 1단계 · 2단계 펼침 목록 · 인쇄 · 주소 복사.
- 목록: 둥근 검색 판 + 알약 칩 → 강좌 · 동아리는 사진 카드 3열, 공지 · 자료 · 질문은 남색 윗선 표 · 줄 목록 → 원형 쪽 번호.
- 폼: 이름-값 표(연한 면 이름 칸) · 둥근 입력 칸 · 알약 단계(지금 단계 남색, 지난 단계 연한 남색) · 고르기 칸(고르면 남색).
- 회원: 흰 둥근 판 + 그림자, 찾기 탭은 미끄러지는 흰 알약.

## 메인 섹션

| 순서 | 섹션 | 형식 | 장치 |
|---|---|---|---|
| 1 | 비주얼 | 왼쪽 글 + 오른쪽 사진 탭 판 | 사진 밖으로 걸친 캡션 카드 |
| 2 | 바로가기 | 떠오른 판 6칸 (첫 칸 남색) | 흰 바탕 · 연한 면 경계에 걸침 |
| 3 | 정규 강좌 | 사진 카드 슬라이드 (한 화면 3장) | |
| 4 | 맞춤 강좌 찾기 | 질문 · 고르기 → 추천 3개 | 비대칭 나눔 |
| 5 | 원데이 특강 | 큰 날짜 줄 (진한 띠) | 큰 숫자 |
| 6 | 학습 공간 | 크기 섞인 사진 모자이크 (1 + 2) | 크기 대비 |
| 7 | 학습 동아리 | 세로 탭 + 넓은 판 (사진 + 정보) | |
| 8 | 현장 소식 | 같은 크기 사진 카드 3 | |
| 9 | 알림 | 탭 목록 + 채운 강조 판 | 비대칭 나눔 |
| 10 | 오시는 길 | 약도 + 정보 줄 | |

- 카드 슬라이드 1개 · 균등 카드 묶음 1개.

## 추가한 클래스 이름

- 틀: `util_bar` · `header_main` · `sub_menu_head` · `sub_menu_list` · `util_menu` · `search_btn` · `all_menu_sheet` · `all_menu_top` · `all_menu_foot` · `link_head` · `roll_stop` · `roll_view` · `roll_track` · `foot_top` · `foot_call` · `foot_body` · `foot_addr` · `foot_copy`
- 공통: `btn_arw` · `btn-light` · `on_photo` · `sec_head` · `sec_eyebrow` · `sec_tools` · `photo_card` · `card_img` · `card_body` · `card_info` · `card_date`
- 메인: `visual_board` · `visual_badge` · `visual_btns` · `visual_tabs` · `visual_photo` · `visual_img` · `visual_cap` · `cap_num` · `course_slider` · `slider_bar` · `slider_dots` · `finder_box` · `finder_ask` · `finder_pick` · `finder_result` · `finder_list` · `row_num` · `oneday_con` · `oneday_head` · `oneday_list` · `oneday_date` · `oneday_body` · `oneday_end` · `closed` · `space_mosaic` · `space_big` · `space_side` · `space_tile` · `space_cap` · `club_con` · `club_tabs` · `club_panels` · `club_panel` · `club_img` · `club_info` · `news_cards` · `notice_con` · `notice_box` · `notice_top` · `notice_tabs` · `notice_list` · `apply_board` · `apply_dday` · `visit_con` · `visit_map` · `visit_road`(`r1` · `r2`) · `visit_park` · `visit_pin` · `visit_info`

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
