# DESIGN — 시안 1 「원고지 학습관」

## 콘셉트

- 유형: 일정 · 달력형. 첫 화면의 주인공은 "이번 주 강좌" 요일 달력.
- 인상: 종이 위에 칸을 그은 원고지. 미색 바탕, 각진 모서리, 굵은 먹색 윗선, 명조 제목.
- 제목 글꼴: Noto Serif KR 600 · 700 (SIL OFL). 본문 Pretendard.
- 모티프: 원고지 칸 (`img/sian_1/motif_grid.svg` 비주얼 오른쪽 세로 줄 · `motif_grid_inv.svg` 공지 어두운 면 · `logo_mark.svg` 로고 표지). 사진은 쓰지 않는다.

## 토큰 (`css/sian_1/layout.css`)

| 토큰 | 값 | 대비 (미색 #FBF8F3 기준) |
|---|---|---|
| `--main_color` | #A3441C (벽돌, 18°) | 5.83:1 · 흰 글자 얹으면 6.17:1 |
| `--sub_color` | #35524A (짙은 청록, 163°) | 8.07:1 |
| `--tit_color` (1 제목) | #1F1A17 | 16.27:1 |
| `--txt_strong` (2 강조) | #3B332D | 11.68:1 |
| `--txt_color` (3 본문) | #5B524A | 7.21:1 |
| `--txt_mute` (4 보조) | #6E655C | 5.39:1 (연한 면 #F3EDE4 위 4.90:1) |
| `--txt_inv` (어두운 면 제목 · 본문) | #F6F1EA | #2A2420 위 13.62:1 |
| `--txt_inv_mute` (어두운 면 보조) | #B5AA9E | #2A2420 위 6.71:1 |
| `--bg_color` · `--bg_soft` | #FBF8F3 · #F3EDE4 | |
| `--radius_sm/md/lg` | 3 · 6 · 10px | |
| `--dur_fast/base/slow` | 120 · 200 · 320ms | |
| `--ease_out` · `--ease_in` | cubic-bezier(.2,.8,.2,1) · (.4,0,1,1) | |

## 틀

- 헤더: 한 줄, 컨테이너 폭, 아래 1px 선. 내리면 위로 숨고 올리면 나온다. 1단계 메뉴는 버튼이고 고르면 아래 벽돌색 막대가 왼쪽에서 그어진다.
- 하위 메뉴: 헤더 아래 전체 폭 가로 띠. 왼쪽 메뉴 이름(명조) + 한 줄 설명, 오른쪽 세로선 뒤에 3열 링크 + 화살표. 8px 위에서 내려오며 나타남.
- 전체 메뉴: 위에서 내려오는 시트(clip-path로 위에서 아래로 열림) + 뒤 어두운 막. 6열 사이트맵, 각 열 머리에 번호 01~06.
- 관련기관: 움직이지 않는 6칸 줄. 칸 사이 세로선.
- 푸터: 연한 미색 면 + 굵은 먹색 윗선. 위 링크 줄(개인정보처리방침만 벽돌색 굵게), 아래 왼쪽 주소, 오른쪽 2×2 연락처 표.
- 맨 위로: 먹색 알약 "맨 위로" + 위 화살표. 맨 위에서는 숨음.
- 페이지 넘김: 헤더 · 푸터 제자리, 본문은 12px 올라오며 나타남.
- 호버 방식(통일): 글자 벽돌색 + 화살표 4px 옮겨 감. 버튼은 색만 바뀜, 누르면 0.98.

## 서브 틀 (`css/sian_1/sub.css`, `tools/build_sian_1.py`가 만든다)

- `references/layouts.md` 3장 C형(위치 띠 + 상자 탭)을 바탕으로 한다.
  - 헤더 바로 아래 벽돌색 얇은 띠에 현재 위치(흰 글자, 사선 꺾쇠 구분)
  - 미색 바탕 + 오른쪽 원고지 칸이 왼쪽으로 옅어짐. 왼쪽 정렬로 메뉴 번호 · 이름(벽돌색 작은 글자) → 명조 큰 화면 제목(h1) → 한 줄 설명, 오른쪽 끝에 인쇄 · 주소 복사 네모 버튼
  - 아래 같은 너비 상자 탭, 현재 탭만 벽돌색으로 채움, 탭 줄 아래 굵은 먹색 선
- 본문: 목록 · 표는 `.inner` 폭, 신청 · 가입 · 인사말 · 연혁은 좁게(`inner narrow`, 1040).
- 목록: 위 회색 검색 상자(분류 칩은 각진 칸, 고르면 먹색) → 건수 줄 → 굵은 먹색 윗선의 줄 목록(왼쪽 큰 명조 숫자 칸 · 가운데 제목 · 오른쪽 금액과 화살표) 또는 표 목록 → 네모 쪽 번호(현재 쪽 먹색).
- 글 보기: 먹색 윗선 → 분류 · 배지 → 명조 제목 → 이름-값 줄 → 본문(46em) → 연한 면 첨부 → 이전/다음 줄 → 목록 버튼(왼쪽).
- 폼: 이름-값 표(왼쪽 연한 면 이름 칸) · 각진 입력 칸 · 체크는 벽돌색 네모, 라디오는 굵은 벽돌색 테두리 원 · 시간과 공간은 고르기 칸(고르면 먹색, 찬 시간은 점선 + 취소선).
- 단계: 아래 굵은 선 + 명조 번호 01 · 02 · 03, 지금 단계 벽돌색, 지난 단계 먹색. 단계 사이는 앞 패널이 사라진 뒤 다음 패널이 8px 올라오며 나타남.
- 확인 창: 먹색 윗선 각진 상자, 0.96 → 1로 커지며 열림, 위험 동작은 빨간 확인 버튼.
- 마이페이지: 먹색 요약 띠(이름 · 신청 수 명조 숫자), 줄 목록 오른쪽에 취소(빨간 테두리) · 증명서 버튼, 탈퇴는 연한 빨강 테두리 상자.

## 메인 섹션

| 순서 | 섹션 | 형식 | 장치 |
|---|---|---|---|
| 1 | 비주얼 | 왼쪽 큰 제목 · 검색 · D-27 안내, 오른쪽 요일 달력(탭 + 미끄러지는 먹색 칸, 주 넘기기) | |
| 2 | 바로가기 | 한 줄 6칸, 첫 칸만 벽돌색 | 겹치기 (비주얼 아래 끝에 걸침) |
| 3 | 모집 중인 강좌 | 대표 하나 + 줄 목록 (7:5) | 큰 숫자 D-3 (윗선 밖으로 올라감) · 비대칭 나눔 |
| 4 | 공간 현황 | 표 · 현황판 | 세로 머리 (세로쓰기 제목) |
| 5 | 공지 · 자료 | 두 색 나눔 (어두운 공지 / 밝은 자료) | 넓고 좁은 리듬 (양끝까지 두 색 띠) |
| 6 | 학습자 이야기 | 큰 글 · 인용 슬라이드 (번호 칸) | 어긋난 정렬 (인용을 오른쪽으로 밀어 시작) |

- 카드 슬라이드: 0개 (인용 슬라이드 1개만). 균등 카드 묶음: 0개.

## 추가한 클래스 이름

- 틀: `gnb_btn` · `sub_menu_head` · `sub_menu_list` · `util_menu` · `search_btn` · `logo` · `logo_txt` · `skip_link` · `all_menu_sheet` · `all_menu_foot` · `foot_wrap` · `foot_links` · `policy_link` · `foot_body` · `foot_addr` · `foot_copy` · `foot_contact` · `toast_box` · `toast_item`
- 메인: `visual_txt` · `visual_eyebrow` · `visual_tit` · `visual_exp` · `visual_search` · `visual_notice` · `visual_cal` · `cal_head` · `cal_range` · `cal_ctrl` · `cal_days` · `cal_day`(`today`) · `cal_dow` · `cal_date` · `cal_cnt` · `cal_panels` · `cal_panel` · `cal_list` · `cal_time` · `cal_info` · `cal_seat`(`full`) · `cal_foot` · `quick_list` · `quick_name` · `main_top` · `course_con` · `course_pick` · `pick_dday` · `pick_info` · `pick_exp` · `pick_dl` · `pick_btns` · `course_side` · `course_list` · `course_row_body` · `course_row_top` · `course_row_meta` · `space_head` · `space_head_txt` · `space_date` · `space_body` · `space_legend` · `space_wrap` · `space_tb` · `slot`(`able` · `used` · `class`) · `news_half` · `news_notice` · `news_data` · `news_top` · `news_list` · `news_date` · `news_body` · `news_meta` · `file_type` · `story_head` · `story_ctrl` · `story_pages` · `story_body` · `story_quote` · `stagger_item`
- 상태 변형: `state.wait`(대기 접수) · `state.soon`(마감 임박)
- 서브 틀 · 안내: `sub_head` · `sub_cate` · `sub_tit` · `sub_exp` · `sub_tools` · `sub_sec` · `intro_box` · `intro_txt` · `intro_side` · `quote_box` · `greet_con` · `greet_sign` · `num_list` · `info_list` · `info_head` · `info_body` · `info_btn` · `tb_wrap` · `flow_list` · `history_tab` · `history_list` · `floor_tab` · `floor_con` · `floor_map` · `floor_room`(`wide` · `core` · `key`) · `floor_info` · `map_box` · `map_road`(`h1` · `v1` · `v2`) · `map_label`(`l1` · `l2`) · `map_pin` · `addr_bar` · `sitemap_list` · `terms_con` · `terms_toc` · `terms_body` · `terms_date` · `twin_con`
- 게시판 · 폼: `row_lead` · `row_body` · `row_top` · `row_meta` · `row_end` · `row_box` · `skel_row` · `pc_col` · `m_hide` · `form_err` · `form_ok` · `radio_group` · `pick_group` · `pick_item` · `file_name` · `step_panel` · `step_tit` · `done_box` · `done_no` · `policy_all` · `policy_head` · `policy_toggle` · `policy_body` · `need`(`opt`) · `popup_dim` · `faq_list` · `faq_q` · `faq_a` · `reply_head` · `my_summary` · `my_user` · `my_count`
- 회원: `member_box`(`wide`) · `member_head` · `member_form` · `pw_field` · `pw_toggle` · `caps_msg` · `member_opt` · `member_links` · `member_join` · `demo_note` · `pw_meter` · `pw_level` · `find_tab` · `find_result`
- 공통 도구: `sian_tool` · `ui_page` · `ui_sec` · `ui_row` · `ui_box`

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
