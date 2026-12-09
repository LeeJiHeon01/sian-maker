---
version: 1
name: Wine Curtain Monthly (와인 막 문화 월보)
description: 한빛시 생활문화재단(가상)용 디자인 언어. 공연 · 전시 · 강좌 소식을 한 달 치 문화 월보처럼 읽게 하는 매거진형 시안. 미색 종이 바탕 위 짙은 와인색 하나로 이끌고, 명조 제목과 거의 직각인 칸, 굵은 먹선으로 칸을 나눈다. 그림자는 거의 쓰지 않는다.

colors:
  primary: "#8c1c48"        # 와인 336° — 주요 버튼, 링크, 선택 (흰 글자 8.9:1)
  brand-900: "#2e0a1a"      # 행사 달력 띠 · 대관 칸 · 검색 판 · 푸터
  accent: "#f0b9c8"         # 짙은 와인 위 강조 글자 · 선 (밝은 바탕 금지)
  hot: "#b04a0c"            # 마감 임박 (미색 4.9:1)
  canvas: "#f7f3ec"         # 미색 종이
  canvas-soft: "#efe8dc"    # 강좌 · 후기 띠
  rule: "#1e1418"           # 먹선

typography: 제목 Noto Serif KR 700/900 (표지 60px, 섹션 40px, 공연 날짜 숫자 76px), 본문 Pretendard 16px/1.7
radius: 2px (칸 · 버튼 · 칩), 4px (큰 판). 둥근 것은 맨 위로 원 하나
lines: 굵은 먹선 3px (메뉴 줄 위 · 목록 머리 · 관련기관 칸), 가는 선 1px
motif: 신문 · 월보 지면 — 가운데 제호, 칸 사이 세로 먹선, 번호 붙은 목차, 큰 날짜 숫자
motion: 표지 목록에 올리면 사진이 흐려졌다 바뀜(220ms), 칸 메가 메뉴가 6px 내려오며 펼쳐짐, 서랍이 오른쪽에서 40px 밀려 들어옴, 검색 판이 위에서 떨어짐, 사진 1.05배 확대
---

## 구성 (메인)
1. 표지 — 왼쪽 큰 사진(7) + 오른쪽 명조 제목 · "12월의 무대" 3편(번호 · 제목 · 날짜 · 센터 · 예매 상태). 올리면 표지 사진 · 날짜 바뀜
2. 바로가기 — 번호 목차 6칸, 표지 아래로 걸침 (겹치기)
3. 12월 공연 예매 — 왼쪽 세로 머리(따라옴, 센터 칩) + 오른쪽 큰 날짜 숫자 줄 (세로 머리 · 큰 숫자)
4. 재단 행사 달력 (짙은 와인) — 월 달력 + 고른 날 행사, 모양으로 구분하는 표시(■ 공연 ● 전시 ▲ 강좌 ○ 행사)
5. 전시 안내 — 큰 사진에 흰 글 상자가 겹침, 아래 작은 전시 2줄은 34% 밀려 시작 (겹치기 · 어긋난 정렬)
6. 문화강좌 — 줄 목록 + 미리보기 (목록 + 미리보기)
7. 문화 매거진 — 큰 칸 · 사진 칸 2 · 글 칸 모자이크 (크기 대비)
8. 시민 후기 — 좁은 폭 큰 인용 한 장씩 (넓고 좁은 리듬)
9. 두 색 나눔 — 짙은 칸 대관 현황 44% / 공지 (비대칭 나눔)

## 헤더 · 푸터 (CLAUDE.md 6-2)
- 3줄: 날짜 · 예매 중 공연 수 · 계정 / 가운데 명조 제호 + 왼쪽 문의 전화 + 오른쪽 검색 · 전체 메뉴 / 굵은 먹선 사이 같은 너비 6칸 메뉴(01–06 번호)
- 따라오지 않음 (data-hd="static")
- 하위 메뉴: 한 칸만 열어도 6칸의 하위가 메뉴 칸 그대로 한 판에 펼쳐짐(세로 먹선), 연 칸만 흰 바탕
- 전체 메뉴: 오른쪽 서랍(데스크톱에서도) — 1단계 명조 + 하위 2열, 아래 문의 전화 · 로그인
- 통합검색: 위에서 내려오는 짙은 와인 판, 큰 명조 입력 칸 + 많이 찾는 말
- 관련기관: 움직이지 않는 칸 표 (왼쪽 제목 칸 + 이름 칸 6개)
- 푸터: 짙은 와인, 정책 링크 줄 → 재단 정보 + 센터 3곳 연락처 표(<table>)
- 맨 위로: 먹선 테두리 원 / 슬라이드 위치: 가는 칸 막대(지금 칸 굵은 와인 선)

## 추가한 클래스 (이 시안)
hd_util · hd_ui · hd_date · hd_live · hd_acct · hd_mast · hd_call · logo_en · logo_ko · gnb_no · gnb_desc · nav_acct · srch_in · srch_rank · sl_btn · chips · chip · chip_cnt · bdg(_ok _few _end _mk _txt) · cov(_lbl _list _item _a _no _txt _tit _meta) · qk(_list _a _no) · shw(_wrap _head _sec _list _row _date _md _body _gen _tit _meta _act _seat) · cal(_sec _main _side _top _mon _nav _tbl _day _mks _mk _lgd _date _item _type _tit _meta _none) · mk_show/exhi/class/event · exh(_sec _main _pic _box _st _tit _desc _dl _more _item _a _thumb _txt _meta) · crs(_list _pv _row _a _fld _tit _when _seat _pvimg _pvfld _pvtit _dl) · mag(_col _card _a _img _txt _kind _tit _sub _date) · rvw(_sec _in _sl _q _by) · half · half_in · rent(_tit _desc _list _row _a _name _free) · ntc(_head _tit _list _row _a _cat _txt _date) · org_list · org_cell · ft_links · ft_body · ft_info · ft_logo · ft_addr · ft_tbl_w · ft_tbl · ft_copy · hero_pic · hero_cap
