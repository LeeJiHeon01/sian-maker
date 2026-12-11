# 시안 18 — 동해산업진흥원

## 콘셉트

- 이름: **해 뜨는 동해의 공고판** — 연한 회청 바탕 위에 흰 판을 층층이 놓고, 놋쇠빛 황토는 마감 임박 판 · 상담 띠 · 강조 숫자에만. 진한 먹빛 띠 하나로 현황을 무겁게 받친다.
- 유형: 정보 · 게시판형 (첫 화면에 통합검색과 마감 임박 공고, 바로 아래 상태 칩으로 거르는 공고 현황표)
- 모티프: **해돋이 반원 + 수평선** — 동해 해돋이를 반원과 가로줄로 줄였다. 로고, 현황 띠 왼쪽 아래(`img/sian_18/motif_sunrise.svg`, 동심원 없음)
- 제목 글꼴: SUIT Variable 800 (자간 -0.025em) · 본문 Pretendard
- 모서리: 판 · 사진 20, 카드 · 줄 12, 버튼 · 칩 · 입력칸 6 (알약은 맨 위로 버튼만)
- 사진: 큰 사진 중심 — 비주얼 1 · 지원 분야 4 · 교육 · 행사 5 · 입주기업 4 칸 (Unsplash 14장, 모두 낮 · 실내 조명, `img/SOURCES.md`)
- 대표색 근거: 놋쇠빛 황토(52°)는 **동해 해돋이의 첫 햇빛**과 지역 기간산업인 **시멘트 · 석회석의 광물빛**을 겹친 색이다. 로고의 반원(해) + 세 줄(수평선 · 산단 지붕)도 같은 이야기를 한다. 청색 계열은 기존 시안이 이미 6개 써서 피했다
- 섹션 머리: 영문 머리글을 쓰지 않는다. 머리 줄은 정보가 있을 때만 한국어로("접수 중 4건 · 마감 임박 2건"), 없으면 제목부터 시작한다 (사용자 피드백 2026-12-11)

## 토큰

| 단계 | 토큰 | 값 | 바탕(#F2F4F6) 대비 |
|---|---|---|---|
| 1 제목 | `--tit_color` | #14161A | 16.4:1 |
| 2 강조 | `--txt_strong` | #2B2F36 | 12.2:1 |
| 3 본문 | `--txt_color` | #4A5059 | 7.4:1 |
| 4 보조 | `--txt_mute` | #5F656E | 5.3:1 · 흰 판 5.9:1 · `--bg_soft` 4.9:1 |
| 어두운 면 제목 · 본문 | `--txt_inv` | #F6F3E8 | #1F1C12 15.3:1 · 대표색 면 4.9:1 |
| 어두운 면 보조 | `--txt_inv_mute` | #B3AD96 | #1F1C12 7.6:1 |
| 대표색 | `--main_color` | #7A6A00 (52°) | 바탕 4.9:1 · 흰 5.4:1, 흰 글자 얹음 5.4:1 |
| 어두운 면 위 대표색 | `--main_light` | #C8B030 | #1F1C12 7.5:1 |
| 연한 대표색 면 | `--main_soft` | #EFE9CF | 위 글자는 제목 · 본문 단계만 (대표색 글자 4.4:1이라 쓰지 않음) |
| 진한 바탕 | `--ad-dark` | #1F1C12 | |

## 헤더 · 메뉴 · 푸터

- 헤더: 흰 한 줄, 컨테이너 폭. 로고 · 1단계 메뉴 7개 · 통합검색 · 로그인 · 먹빛 "메뉴" 버튼. 내리면 위로 숨고 올리면 나온다 (포커스가 안에 있으면 숨지 않음).
- 하위 메뉴: 메뉴 항목 바로 아래 작은 흰 카드 — 2단계 목록 + 아래 줄에 담당 팀 전화.
- 전체 메뉴: 왼쪽에서 밀려 나오는 서랍(최대 440). 맨 위 검색 칸(열면 여기로 포커스) + 1단계 7묶음(번호 · 이름 왼쪽, 2단계 오른쪽) + 아래 상담 전화. 헤더 검색 버튼도 이 서랍을 연다.
- 관련기관: 움직이지 않는 4열 칸 표, 로고는 연한 회색 → 올리거나 포커스하면 원래 색 + 새 창 아이콘.
- 푸터: 흰 판, 굵은 3px 윗선. 왼쪽 로고 · 운영 시간, 오른쪽 사업장 3곳 칸(이름 · 주소 · 큰 전화), 아래 약관 줄.
- 맨 위로: 글자 붙은 흰 알약.

## 메인 섹션

| 섹션 | 형식 | 장치 · 패턴 |
|---|---|---|
| 비주얼 | 벤토: 큰 사진 판(64%) + 통합검색 판 + 마감 임박 채운 판 | G-04 벤토 · X-02 튀어나온 탭 · C-03 흰 판 위 회색 칩 · 큰 숫자 D-3 |
| 바로가기 | 흰 판 한 줄 6칸, 첫 칸만 연한 대표색 | 칸마다 보조 줄(접수 중 건수 등) |
| 사업공고 | 상태 칩 거르기 + 현황표(마감 7일 이내 줄은 왼쪽 대표색 선) | 표 · 현황판 |
| 기업지원사업 | 큰 사진(7) + 아코디언(5), 연 분야로 사진 바뀜 | G-08 · 비대칭 · 겹치기(사진 이름표) |
| 지원 현황 | 진한 먹빛 띠, 전년 대비 표(2025 · 2026 · 증가율 막대) + 기준 시점 | X-04 · 장식 없는 표 (큰 숫자 + 원 장식은 사용자 피드백으로 뺌) |
| 교육 · 행사 | 날짜 줄 목록 + 오른쪽 미리보기 판 | 목록 + 미리보기 |
| 입주기업 | 상자 없는 괘선 카드 4열, 짝수 칸 64 내려 엇갈림 | G-03 · 엇갈린 높이 |
| 알림마당 | 세로 머리 + 탭 + 흰 줄(테두리 없음) | 세로 머리 · C-03 |
| 처음 신청하는 기업 | 번호를 여백에 걸고 제목 시작점에 본문 맞춤 | T-05 |
| 상담 띠 | 대표색 채운 띠 + 먹빛 채운 버튼 + 테두리 전화 | C-02 |

## 추가한 이름

- 틀 · 메인: `visual_wrap` · `visual_photo` · `visual_txt` · `visual_exp` · `visual_side` · `visual_search` · `search_tab` · `hot_tit` · `hot_list` · `visual_due` · `due_head` · `due_label` · `due_num` · `due_meta` · `quick_list` · `biz_filter` · `biz_tb` · `sup_wrap` · `sup_photo` · `sup_list` · `sup_item` · `sup_btn` · `sup_no` · `sup_count` · `sup_panel` · `stat_wrap` · `stat_head` · `stat_basis` · `stat_tb` · `tb_stat` · `stat_rate` · `stat_bar` · `edu_wrap` · `edu_list` · `edu_date` · `edu_body` · `edu_meta` · `edu_view` · `edu_img` · `edu_txt` · `tenant_room` · `tenant_basis` · `tenant_list` · `tenant_img` · `tenant_exp` · `tenant_where` · `tenant_more` · `board_wrap` · `board_head` · `board_body` · `board_list` · `board_date` · `board_more` · `step_wrap` · `step_head` · `step_num` · `cta_wrap` · `cta_btns`
- 헤더 · 바닥: `header_row` · `gnb_btn` · `sub_menu_list` · `sub_menu_foot` · `util_menu` · `util_btn` · `util_login` · `all_menu_panel` · `all_search` · `all_menu_foot` · `foot_top` · `foot_sites` · `foot_bottom` · `foot_links` · `policy_link`
- 공통: `main_head` · `eyebrow` · `link_more`(`inv`) · `d_day` · `tab_list` · `state`(`ing` · `soon` · `end`) · `btn-line-light` · `form_err` · `due`(마감 임박 줄)

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
