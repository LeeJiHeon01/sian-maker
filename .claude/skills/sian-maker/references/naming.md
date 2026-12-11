# 사용자 화면 이름 사전

`SKILL.md` 4-4(유틸) · 4-7(클래스 이름)의 상세다. 사용자 시안의 CSS · 마크업 · `ui.js`를 쓰기 전에 읽는다. 관리자 화면은 이 문서를 쓰지 않는다(`admin/ADMIN.md` 4장).

- **"기준"** 칸은 `base-css/`에 실제로 있는 이름이다. 같은 역할이면 반드시 이 이름을 쓴다.
- **"새 이름"** 칸은 기준 CSS에 없어서 이 스킬이 정한 이름이다. 이 이름으로 통일한다.
- 여기 없는 부품이 필요하면 `SKILL.md` 4-7 규칙으로 새로 짓고, 만든 이름을 `DESIGN-sian_N.md`의 "추가한 이름"에 적는다.

---

## 1. 유틸 (`css/common/utilities.css`)

| 종류 | 기준 | 새 이름 |
|---|---|---|
| 글자 정렬 | `tac` `tar` `tal` | |
| flex 정렬 | `just-end` `align-center` `align-end` | |
| 바깥 여백 | `mt0` `mt10` `mt20` `mt30` · `mb0` `mb10` `mb20` `mb30` · `mr5` `mr10` · `ms0` | |
| 안쪽 여백 | `p10` `p15` | |
| 글자색 | `txt_primary` `txt_secondary` `txt_success` `txt_danger` `txt_info` `txt_dark` `txt_gray` `txt_white` | `txt_num`(숫자 고정폭), `fontWtBold`(굵게) |
| 배경 | `bg_primary` `bg_secondary` `bg_success` `bg_warning` `bg_danger` `bg_info` `bg_light` `bg_dark` `bg_gray` `bg_white` · 연한 면 + 같은 색 글자 `bg_primary_rgb` `bg_secondary_rgb` `bg_success_rgb` `bg_warning_rgb` `bg_danger_rgb` `bg_info_rgb` | |
| 테두리 | `bd_all` `bd_top` `bd_bottom` `bd_left` `bd_right` | |
| 너비(%) | `width10` `width20` `width30` `width33` `width40` `width50` `width60` `width70` `width80` `width90` | `width5` `width15` `width25`(좁은 표 칸용) |
| 입력 칸 너비(px) | `input40` `input60` `input80` `input100` `input200` `input300` `input400` `input500` `inputFull` | |
| 말줄임 | `ellip`(한 줄) `ellip2`(두 줄) `ellip3`(세 줄) | |
| 둥글기 | `rd10` | |
| 화면 폭별 표시 | `min640` `min768` | `pc_only` |
| 그 밖 | `marking`(필수 `*`) · `sr_only`(숨김 글자) · `pointer` | |

- 숨김 글자는 `sr_only` 하나만 쓴다.

---

## 2. 부품

### 틀 · 메인 · 서브 (기준 CSS에 없음 — 전부 새 이름)

| 역할 | 이름 |
|---|---|
| 틀 | `inner` · `header_wrap` · `gnb_nav` · `sub_menu` · `top_menu` · `all_menu_btn` · `all_menu`(`all_menu_top` · `all_menu_body` · `all_sub`) · `all_close_btn` · `link_rolling`(관련기관 · 협력기관 띠: `link_head` · `roll_stop` · `roll_view` · `roll_track` · `roll_list`) · `foot_left` · `foot_right` · `top_btn`(맨 위로) |
| 메인 | `main_wrap` · `main_visual` · `main_quick` · `main_역할`(섹션마다, 예 `main_notice`) · `main_tit`(섹션 제목) · `main_exp`(섹션 설명) · `link_more`(더보기) |
| 서브 틀 | `sub_wrap` · `sub_top` · `location`(현재 위치) · `sub_tab_menu` · `sub_con` · `sm_tit` · `semi_tit` |
| 단계 · 탈퇴 | `step_list` · `leave_box` |

### 목록 · 검색

| 역할 | 기준 | 새 이름 |
|---|---|---|
| 검색 상자 | `search_box` > `inner_search` | |
| 분류 칩 | | `cate_chip`(묶음 `cate_list`) |
| 목록 윗줄 | | `bbs_top`(건수 `total`) |
| 목록 형태 | `bbsList`(표 목록) | `bbs_type_list`(글 줄 목록) · `bbs_type_gallery`(카드 목록) |
| 목록 칸 | `cate` · `tit` · `txt` · `date_form` | `bbs_num` · `bbs_date` · `bbs_badge` |
| 빈 상태 | `no_list`(목록) · `nodata`(썸네일 칸 안) | |
| 불러오는 중 | | `skel_box` · `skel_line` |
| 쪽 번호 | `pagination` > `page_control`(처음 · 이전 · 다음 · 끝) · `num_btn` · `page_item`(현재 `.on`) | |

### 글 보기

| 역할 | 기준 |
|---|---|
| 감싸기 · 머리 | `bbsView` · `bbsView_header` · `bbsView_tit`(분류 `state`) · `bbsView_info` |
| 본문 · 첨부 | `bbsView_body` · `bbsView_contents` · `bbsView_file` · `file_list` |
| 이전 · 다음 글 | `view_paging` > `prev_btn` · `next_btn` |
| 댓글 · 답변 | `commentArea`(`comment_list` · `comment_box`) · `replyArea` |
| 공유 | `sns_box` · `sns_btn` (공유 아이콘은 Lucide `icon-share-2`, SNS 로고는 boxicons `bxl-`) |

### 이름-값 표 · 폼

| 역할 | 기준 |
|---|---|
| 이름-값 표 | `dl_tb_group` > `dl_tb_row` > `dl_tb`(`dt` 이름 · `dd` 값) · 두 쌍 한 줄 `dl_tb_twin` · 비율 `dl_tb_25x75` `dl_tb_5x5` · 머리 `dl_tb_head` · 안쪽 표 `inner_dl_tb` |
| 폼 칸 | `form_group` · `form_label` · `form_control` · `form_select` · `form_number` · `form_exp`(칸 설명) · `input_group` · `input_field` · `input_unit`(단위) |
| 날짜 | `date_wrap` · `date_form` · `period`(기간) |
| 선택 | `designChk` · `designRadio` · `starRadio`(별점, 안쪽 `star_box` · `star_img`) |
| 파일 | `designFile` · `upload_wrap` · `file_box` · `file_on`(올라간 칸) · `thumb_wrap`(`thumb_img` · `thumb_name`) |
| 주소 · 전화 | `address` · `addr_view` · `phone_num` |
| 약관 | `policy_wrap` · `policy` |

### 버튼 · 표시 · 글

| 역할 | 기준 |
|---|---|
| 버튼 | `btn` + 색 `btn-{색}`(채움) · `btn-line-{색}`(테두리) · `btn-smth-{색}`(연한 면) · 아이콘만 `btn-icon` · 크기 `sm` `lg` `xm` |
| 버튼 줄 | `btn_wrap`(`btn_left` · `btn_right`) · 두 개 나란히 `twin_btns` · 제출 `btn_submit` |
| 배지 · 상태 | `badge`(크기 `md`) · `state`(진행 `ing` · 끝 `end`는 새 이름) |
| 설명 글 | `exp_wrap` · `exp_title` · `exp_txt`(강조 `mark`) · `exp_mark` · `info_box` · `def_box` · `line_box` |
| 목록 점 | `list_st_dot`(크기 `lg`) · `list_st_dash` · `bul_list` |
| 차트 | `chart_box`(제목 · 설명 · 그림 감싸기) · `chart_canvas`(canvas 자리, 높이 `--chart_h`) · `chart_table`(Chart.js를 못 불러올 때 보이는 표) — 안쪽은 `Kit.chart`가 그린다 |
| 표 · 그림 | `tb_normal` · `scrollTable` · `tbFixed` · 좁은 화면 세로 줄 `tb_m_block` · `img_box` |
| 창 | `popup_box`(`popup_header` · `popup_tit` · `popup_body`) · `close_btn` |

{색} = `primary` `secondary` `success` `warning` `danger` `info` `light` `dark` `gray`.

---

## 3. 상태 — 클래스 하나, 나머지는 속성

- 시안 CSS가 상태를 나타내는 **클래스는 `.on` 하나**다 (현재 메뉴 · 선택 · 헤더 스크롤 · 쪽 번호 현재 칸). `is_` · `active` · `open` 같은 이름을 만들지 않는다.
- 공통 JS(`core.js` · `kit.js`)가 바꾸는 상태는 **클래스가 아니라 속성**이다. 시안 CSS는 이 속성으로 모양을 바꾼다.

| 상태 | 공통 JS가 바꾸는 것 | 시안 CSS 선택자 예 |
|---|---|---|
| 하위 메뉴 · 전체 메뉴 · 아코디언 열림 | 버튼 `aria-expanded="true"`, 패널 `data-state="open"` (닫히는 중 `closed`, 다 닫히면 `hidden` · `SKILL.md` 8-6-2) | `.all_menu[data-state="open"]` |
| 창(모달) · 드롭다운 · 토스트 열림 | `App.show`: `hidden` 없앰 → `data-state="open"` / `App.hide`: `data-state="closed"` → 움직임 끝 → `hidden` | `.popup_box[data-state="open"]` |
| 탭 표시 막대 위치 | tablist에 `--tab_x` · `--tab_w` | `[role="tablist"]::after { transform: translateX(var(--tab_x)) }` |
| 목록 차례 등장 | 앞 6줄에 `--i` | `transition-delay: calc(var(--i) * 35ms)` |
| 탭 선택 | `aria-selected="true"`, 패널 `hidden` | `[role="tab"][aria-selected="true"]` |
| 현재 화면 · 현재 쪽 | `aria-current="page"` (+ 시안이 원하면 `.on`) | `[aria-current="page"]` |
| 헤더 스크롤 | `<html data-scroll="down|up|top">` | `[data-scroll="down"] .header_wrap` |
| 스크롤 등장 | `data-reveal="shown"` | `[data-reveal="shown"]` |
| 슬라이드 정지 | 버튼 `aria-pressed="true"` | `.swiper_stop[aria-pressed="true"]` |
| 메뉴 · 창 열린 화면 | `<body data-lock="true">` | `[data-lock="true"]` |

- 시안 전용 JS(`ui.js` · 화면 js)가 모양을 바꿀 때도 위 속성을 먼저 쓰고, 속성이 맞지 않을 때만 `.on`을 쓴다.
