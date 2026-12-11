# 시안 4 — 오르빗웍스 (ORBIT WORKS) 기업 홈페이지

## 콘셉트

- 이름: **궤도 위의 공장** — 딥 네이비 바탕 위 전면 사진과 아주 큰 제목 글자, 일렉트릭 블루는 버튼 · 숫자 · 궤도 선에만.
- 유형: 데이터 · 현황형 (기업 경쟁력 숫자판이 메인 가운데 주인공) + 전면 사진 비주얼
- 사용자가 정한 것: 메인 컬러(딥 네이비 · 일렉트릭 블루 · 화이트), 메인 · 서브 카피, 메뉴 5개, 메인 구성 순서, CTA 두 개 → 그대로 따른다
- 모티프: **궤도(orbit)** — 가는 동심 호 + 호 위의 작은 점. 비주얼 오른쪽 아래, 경쟁력 띠 배경, 푸터 워드마크 옆 (`img/sian_4/motif_orbit.svg`)
- 제목 글꼴: Wanted Sans Variable 800 (자간 -0.04em, 비주얼 제목 최대 104px) · 본문 Pretendard
- 모서리: 중간 12px (카드 · 판 · 버튼 · 입력칸 모두 12, 칩만 999)
- 사진: 전면 사진 중심 (Unsplash 11장, `img/SOURCES.md`)

## 토큰

| 단계 | 토큰 | 값 | 바탕 대비 |
|---|---|---|---|
| 1 제목 | `--tit_color` | #0A1024 | 흰 18.9:1 |
| 2 강조 | `--txt_strong` | #2A3349 | 흰 약 13:1 |
| 3 본문 | `--txt_color` | #4B546B | 흰 7.6:1 |
| 4 보조 | `--txt_mute` | #667089 | 흰 4.9:1 · 연한 면 4.5:1 |
| 어두운 면 제목 · 본문 | `--txt_inv` | #F2F5FF | #070D1F 17.8:1 |
| 어두운 면 보조 | `--txt_inv_mute` | #9AA6C4 | #070D1F 7.9:1 |
| 대표색 | `--main_color` | #2E5BFF (227°) | 흰 5.2:1, 흰 글자 얹음 5.2:1 |
| 어두운 면 위 파랑 | `--sub_color` | #8DB0FF | #070D1F 9.0:1 |
| 진한 바탕 | `--ad-dark` | #070D1F | |
| 진한 바탕 2 | `--navy_2` | #0D1733 | |

## 헤더 · 메뉴 · 푸터

- 헤더: 비주얼 위에 투명하게 얹힌 한 줄(로고 · 메뉴 5개 · KOR/ENG · 프로젝트 문의 · 전체 메뉴). 내리면 **화면에서 띄운 캡슐**로 바뀐다(높이 72 그대로, 위에서 12px 내려오며 진한 네이비 면 · 선 · 그림자가 생김 — 레이아웃 값은 움직이지 않는다).
- 하위 메뉴: **설명 붙은 전체 폭 판** — 메뉴마다 판 하나. 왼쪽 1단계 이름 + 한 줄 설명, 오른쪽 하위 메뉴(이름 + 한 줄 설명 + 화살표). `core.js` `initGnb`(`data-gnb` · `data-gnb-btn`)를 그대로 쓴다.
- 전체 메뉴: 전체 화면 판. 왼쪽 큰 번호 1단계 목록, 각 열에 하위 메뉴, 아래 연락처 줄.
- 푸터: 진한 네이비, 위 전체 폭 큰 워드마크(ORBIT WORKS), 사이트맵 5열 + 회사 정보, 아래 약관 링크 · 저작권.
- 맨 위로: **진행률 테두리 원** (읽은 만큼 원 테두리가 참).

## 메인 구성 (사용자가 정한 순서)

| 칸 | 형식 | 바탕 | 깨는 장치 |
|---|---|---|---|
| 비주얼 | 전면 사진 슬라이드 3장 + 아주 큰 제목 + CTA 2개 + 칸 나눈 진행 막대 · 멈춤 | 사진 + 네이비 막 | 큰 글자 |
| 핵심 사업영역 | 세로 사진 4칸, 2 · 4번째 칸이 아래로 엇갈림, 올리거나 포커스하면 설명이 올라옴 | 흰 | 엇갈린 높이 |
| 기업 경쟁력 | 세로 머리(왼쪽 고정 제목) + 큰 숫자 줄 4개 + 비교 막대 | 진한 네이비 띠 | 세로 머리 · 큰 숫자 |
| 주요 프로젝트 | 큰 사진 카드 1 + 가로 카드 3 (크기 대비) | 연한 면 | 크기 대비 |
| 고객사 | 왼쪽 고정 제목 + 선으로만 나눈 로고 칸(회색 → 올리면 원래 색), 움직이지 않음 | 흰 | 비대칭 4:8 |
| 문의하기 | 일렉트릭 블루 채운 판 + 판 위로 걸친 흰 문의 폼 | 파랑 판 | 겹치기 · 비대칭 7:5 |

- 메인 섹션 수는 사용자가 정한 구성(5개)을 따른다. 스킬 기본값 7개보다 적은 것은 사용자 지정이라 예외.
- 카드 슬라이드 없음. 슬라이드는 비주얼 하나.

## 추가한 클래스 이름

- 헤더 · 메뉴: `header_wrap` · `header_row` · `logo` · `gnb_nav` · `gnb_btn` · `sub_menu`(`sub_menu_head` · `sub_menu_list`) · `util_menu` · `lang_btn` · `cta_btn` · `all_menu_btn` · `all_menu`(`all_menu_top` · `all_menu_body` · `all_sub` · `all_menu_foot`) · `all_close_btn`
- 비주얼: `main_visual` · `visual_slide` · `visual_img` · `visual_txt` · `visual_tit` · `visual_exp` · `visual_btns` · `visual_ctrl` · `visual_seg` · `visual_stop`
- 섹션 머리: `sec_head` · `sec_eyebrow` · `sec_tit` · `sec_exp` · `more_link`
- 사업영역: `biz_cols` · `biz_col` · `biz_img` · `biz_body` · `biz_num` · `biz_tags`
- 경쟁력: `main_power` · `power_head` · `power_list` · `power_num` · `power_bar`
- 프로젝트: `pj_board` · `pj_big` · `pj_side` · `pj_card` · `pj_img` · `pj_body` · `pj_metric`
- 고객사: `client_wrap` · `client_head` · `client_list`
- 문의: `main_contact` · `contact_board` · `contact_info` · `contact_form` · `form_group` · `form_label` · `form_control` · `form_select` · `designChk` · `pick_group` · `contact_done`
- 푸터: `foot_wrap` · `foot_mark` · `foot_cols` · `foot_info` · `foot_bottom` · `top_btn`

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
