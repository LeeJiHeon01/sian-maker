# PAGES

## 시안 목록

| 화면 | 파일 | 내용 |
|---|---|---|
| 시안 목록 | `jsp/index.jsp` | 시안 번호 · 이름 · 콘셉트 · 메인 · 컴포넌트 모음 링크 |

## 시안 1 — 가람시 평생학습관

경로 앞부분 `jsp/sian_1/` 생략. 같은 경로 · 같은 이름 JS는 `js/sian_1/`에 있다 (JS 칸이 "-"이면 동작 없는 안내 화면).

| 메뉴 | 하위메뉴 | 파일 | 내용 | JS | 이동 |
|---|---|---|---|---|---|
| 메인 | - | `index.jsp` | 달력 비주얼, 바로가기, 모집 강좌, 공간 현황, 공지 · 자료, 학습자 이야기 | O | 각 메뉴 |
| 컴포넌트 모음 | - | `ui.jsp` | 공통 부품 | - | - |
| 학습관 소개 | 인사말 | `about/greeting/greeting.jsp` | 관장 인사(큰 인용), 운영 목적 3가지 | - | |
| | 연혁 | `about/history/history.jsp` | 연도별 연혁(dl), 10년 단위 탭 `?tab=` | O | |
| | 시설 안내 | `about/facility/facility.jsp` | 층별 탭 `?tab=` + 층 도면(마크업) + 공간 표 | O | 대관 신청 |
| | 오시는 길 | `about/location/location.jsp` | 약도(마크업) + 주소 복사, 대중교통 표 · 주차 안내 | - | |
| 강좌 신청 | 정규 강좌 | `course/regular/regularList.jsp` | 분야 칩 · 상태 거르기 · 검색 · 건수 · 쪽 번호 · 빈/오류 상태 | O | 상세 |
| | (상세) | `course/regular/regularDetail.jsp` | `?id=` 강좌 정보 · 일정 표 · 강사 · 유의사항, 이전/다음 | O | 신청 · 목록 |
| | (신청) | `course/regular/regularForm.jsp` | 3단계(동의 → 정보 → 확인) + 완료(신청번호) → `App.store` | O | 마이페이지 수강 내역 |
| | 원데이 특강 | `course/oneday/onedayList.jsp` | 날짜순 목록 + 날짜 칩 | O | 상세 |
| | 온라인 강좌 | `course/online/onlineList.jsp` | 분야 칩 · 검색 · 영상 길이 | O | 상세 |
| | 수강 신청 안내 | `course/guide/guide.jsp` | 신청 절차 흐름, 수강료 · 감면 표, 환불 기준 표 | - | 정규 강좌 |
| 학습 공간 | 공간 안내 | `space/space/space.jsp` | 공간 6곳 이름-값 카드 줄, 이용 수칙 | - | 대관 신청 |
| | 대관 신청 | `space/rental/rentalForm.jsp` | 3단계(공간 · 날짜 · 시간 → 신청자 → 확인) + 완료 → `App.store` | O | 마이페이지 대관 내역 |
| | 대관 현황 | `space/status/rentalStatus.jsp` | 날짜 칩(7일) + 공간 × 시간 현황표 | O | 대관 신청 |
| 학습 동아리 | 동아리 찾기 | `club/club/clubList.jsp` | 분야 칩 · 모집 여부 · 검색 | O | 상세 |
| | (상세) | `club/club/clubDetail.jsp` | 소개 · 모임 정보 · 가입 문의 | O | 목록 |
| | 동아리 등록 | `club/register/clubForm.jsp` | 등록 신청서(파일 첨부 · 동의) + 완료 | O | |
| | 활동 소식 | `club/news/clubNewsList.jsp` | 글 줄 목록 | O | 상세 |
| | (상세) | `club/news/clubNewsDetail.jsp` | 글 보기 | O | 목록 |
| 알림 마당 | 공지사항 | `community/notice/noticeList.jsp` | 고정 공지 맨 위 · 분류 · 검색 · 표 목록 · 쪽 번호 | O | 상세 |
| | (상세) | `community/notice/noticeDetail.jsp` | 글 보기 · 첨부 · 이전/다음 | O | 목록 |
| | 학습 자료실 | `community/archive/archiveList.jsp` | 파일 형식 칩 · 검색 · 목록 | O | 상세 |
| | (상세) | `community/archive/archiveDetail.jsp` | 글 보기 · 첨부 여러 개 | O | 목록 |
| | 자주 묻는 질문 | `community/faq/faq.jsp` | 분류 칩 · 검색 · 아코디언 | O | 묻고 답하기 |
| | 묻고 답하기 | `community/qna/qnaList.jsp` | 답변 상태 · 비공개 표시 · 검색 | O | 상세 · 작성 |
| | (상세) | `community/qna/qnaDetail.jsp` | 질문 + 답변(`replyArea`) · 삭제(확인 창) | O | 목록 |
| | (작성) | `community/qna/qnaForm.jsp` | 분류 · 제목 · 내용 · 비공개 · 첨부 · 검사 | O | 상세 |
| 마이페이지 | 수강 내역 | `mypage/course/myCourse.jsp` | 회원 요약 · 상태 칩 · 내역 · 수강 취소(확인 창) | O | 강좌 상세 |
| | 대관 내역 | `mypage/rental/myRental.jsp` | 상태 칩 · 내역 · 대관 취소(확인 창) | O | 대관 신청 |
| | 회원정보 수정 | `mypage/info/myInfo.jsp` | 비밀번호 재확인 → 정보 수정 → 탈퇴 영역(확인 창) | O | |
| 회원 | 로그인 | `member/login/login.jsp` | 아이디 저장 · Caps Lock · 비밀번호 보기 → 가상 회원 통과 | O | 마이페이지 |
| | 회원가입 | `member/join/join.jsp` | 3단계(약관 → 정보: 중복 확인 · 비밀번호 세기 → 완료) | O | 로그인 |
| | 아이디 · 비밀번호 찾기 | `member/find/find.jsp` | 탭(`?tab=`) · 검사 · 결과 | O | 로그인 |
| 도움 | 통합검색 | `help/search/search.jsp` | `?q=` · 게시판 묶음 결과 · 많이 찾는 말 · `<mark>` | O | 각 상세 |
| | 사이트맵 | `help/sitemap/sitemap.jsp` | 전체 메뉴 | - | 각 화면 |
| | 개인정보처리방침 | `help/policy/policy.jsp` | 목차 + 조항 | - | |
| | 이용약관 | `help/terms/terms.jsp` | 목차 + 조항 | - | |

## 시안 2 — 가람시 평생학습관 2

화면 목록 · 파일 이름 · 동작은 시안 1 표와 같다 (경로의 `sian_1`을 `sian_2`로). 생성 스크립트는 `tools/build_sian_2.py`, 브라우저 저장소 이름은 `sian2_*`.

| 시안 1과 다른 점 | 내용 |
|---|---|
| 서브 틀 | 위치 줄 + 큰 제목 + 메뉴 사진 배너(소개 · 강좌 · 공간 · 동아리 · 알림) + 남색 알약 이동 띠(홈 · 1단계 · 2단계 펼침 목록 · 인쇄 · 주소 복사) |
| 강좌 목록 3종 · 동아리 찾기 | 사진 카드 3열 (`card_list`) |
| 강좌 상세 · 동아리 소개 | 큰 사진 (목록 카드 사진에서 이어지는 화면 전환) |
| 공간 안내 · 시설 안내 | 공간마다 · 층마다 사진 |
| 메인 | `jsp/sian_2/index.jsp` — 모든 링크가 실제 화면 (관련기관 띠만 준비 중) |

## 시안 3 — 다온시 소상공인 · 상권지원센터

경로 앞부분 `jsp/sian_3/` 생략. 같은 경로 · 같은 이름 JS는 `js/sian_3/`에 있다. 서브 틀과 본문은 `tools/build_sian_3.py`가 만든다(틀을 고칠 때는 이 파일을 고쳐 다시 실행). 저장소 키는 `sian3_`.

| 메뉴 | 하위메뉴 | 파일 | 내용 | JS |
|---|---|---|---|---|
| 메인 | - | `index.jsp` | 가게 지도 비주얼(업종 거르기 · 가게 카드), 바로가기, 지원사업 현황표, 정책자금, 골목 이야기, 교육 · 컨설팅 타임라인, 성공 가게, 상담 예약 + 빈 시간, 알림 3단 | O |
| 컴포넌트 모음 | - | `ui.jsp` | 공통 부품 | - |
| 센터 소개 | 인사말 | `about/greeting/greeting.jsp` | 센터가 무엇을 하려는 곳인지 말씀드립니다. | - |
|  | 하는 일 | `about/work/work.jsp` | 센터가 하는 네 가지 일과 상담 순서입니다. | - |
|  | 오시는 길 | `about/location/location.jsp` | 버스 · 지하철 · 주차와 찾아가는 상담 버스입니다. | - |
| 지원사업 | 지원사업 공고 | `support/biz/bizList.jsp` | 접수 중인 지원사업을 분야별로 찾아 신청합니다. | O |
|  | 공고 보기 | `support/biz/bizDetail.jsp` | 지원 내용 · 대상 · 서류 · 절차를 확인합니다. | O |
|  | 지원사업 신청 | `support/biz/bizForm.jsp` | 세 단계로 신청하고 신청번호를 받습니다. | O |
|  | 정책자금 안내 | `support/fund/fund.jsp` | 가게 사정에 맞는 정책자금 네 가지와 신청 순서입니다. | - |
|  | 맞춤 지원 찾기 | `support/finder/finder.jsp` | 지금 필요한 것을 고르면 맞는 지원사업 · 자금 · 교육을 골라 드립니다. | O |
| 상권 정보 | 가게 찾기 지도 | `market/map/shopMap.jsp` | 센터 지원을 받은 골목 가게를 지도에서 찾습니다. | O |
|  | 상권 분석 | `market/analysis/analysis.jsp` | 골목별 가게 수 · 오가는 사람 · 매출 · 빈 점포입니다. | O |
|  | 골목상권 소개 | `market/alley/alley.jsp` | 다온시 대표 골목 세 곳을 소개합니다. | - |
| 교육 · 컨설팅 | 경영 교육 | `edu/edu/eduList.jsp` | 세무 · 마케팅 · 디지털 교육을 날짜순으로 봅니다. | O |
|  | 교육 보기 | `edu/edu/eduDetail.jsp` | 때 · 장소 · 강사 · 순서를 확인합니다. | O |
|  | 교육 신청 | `edu/edu/eduForm.jsp` | 세 단계로 신청합니다. | O |
|  | 1:1 컨설팅 예약 | `edu/consult/consultForm.jsp` | 분야 · 날짜 · 시간을 골라 무료 상담을 예약합니다. | O |
|  | 교육 신청 안내 | `edu/guide/guide.jsp` | 신청 순서와 이용 기준입니다. | - |
| 알림 마당 | 공지사항 | `community/notice/noticeList.jsp` | 지원사업 · 교육 · 센터 소식을 알립니다. | O |
|  | 공지 보기 | `community/notice/noticeDetail.jsp` | 공지 내용과 첨부 파일을 확인합니다. | O |
|  | 자료실 | `community/archive/archiveList.jsp` | 신청 서식 · 상권 분석 보고서 · 안내서를 내려받습니다. | O |
|  | 자료 보기 | `community/archive/archiveDetail.jsp` | 자료 설명과 파일을 확인합니다. | O |
|  | 자주 묻는 질문 | `community/faq/faq.jsp` | 지원사업 · 자금 · 교육 · 회원에 대해 자주 받는 질문입니다. | O |
|  | 묻고 답하기 | `community/qna/qnaList.jsp` | 궁금한 점을 남기면 평일 이틀 안에 답합니다. | O |
|  | 질문 보기 | `community/qna/qnaDetail.jsp` | 질문과 답변을 확인합니다. | O |
|  | 질문 남기기 | `community/qna/qnaForm.jsp` | 분류와 제목, 내용을 적어 질문을 남깁니다. | O |
| 마이페이지 | 신청 내역 | `mypage/apply/myApply.jsp` | 신청한 지원사업 · 교육을 확인하고 취소합니다. | O |
|  | 상담 예약 내역 | `mypage/consult/myConsult.jsp` | 예약한 상담을 확인하고 취소합니다. | O |
|  | 회원정보 수정 | `mypage/info/myInfo.jsp` | 연락처와 알림 받기를 바꾸고, 탈퇴할 수 있습니다. | O |
| 회원 | 로그인 | `member/login/login.jsp` | 아이디와 비밀번호로 로그인합니다. | O |
|  | 회원가입 | `member/join/join.jsp` | 약관 동의 · 정보 입력 두 단계로 가입합니다. | O |
|  | 아이디 · 비밀번호 찾기 | `member/find/find.jsp` | 가입할 때 쓴 휴대전화 번호로 찾습니다. | O |
| 이용 도움 | 통합검색 | `help/search/search.jsp` | 지원사업 · 교육 · 공지 · 자료를 한 번에 찾습니다. | O |
|  | 사이트맵 | `help/sitemap/sitemap.jsp` | 누리집의 모든 화면입니다. | - |
|  | 개인정보처리방침 | `help/policy/policy.jsp` | 센터가 어떤 개인정보를 왜, 얼마 동안 처리하는지 알립니다. | - |
|  | 이용약관 | `help/terms/terms.jsp` | 누리집 이용 조건과 절차입니다. | - |

- 이동: 공고 목록 → 상세 → 신청(3단계) → 신청 내역 / 교육 목록 → 상세 → 신청 → 신청 내역 / 컨설팅 예약 → 상담 예약 내역 / 맞춤 지원 찾기 결과 → 공고 · 교육 상세 / 메인 골목 → 상권 분석 `?tab=` / 메인 가게 카드 → 가게 찾기 지도 `?shop=` / 정책자금 메인 탭 → 정책자금 `#f1~f4`
- 바깥 링크(관련기관 · 이메일무단수집거부)만 `data-soon`

## 시안 4 — 오르빗웍스 (ORBIT WORKS) 기업 홈페이지

| 메뉴 | 하위메뉴 | 파일 | 내용 | 이동 |
|---|---|---|---|---|
| 메인 | - | `jsp/sian_4/index.jsp` | 전면 사진 비주얼 · 핵심 사업영역 · 기업 경쟁력 · 주요 프로젝트 · 고객사 · 문의하기(폼 검사 · 접수) | 솔루션 알아보기 → `#business`, 프로젝트 문의 → `#contact` |
| 컴포넌트 모음 | - | `jsp/sian_4/ui.jsp` | 버튼 · 배지 · 폼 칸 · 고르기 버튼 · 체크 · 내려받기 · 토스트 | - |

- 메뉴(회사소개 / 사업영역 / 핵심기술 / 구축사례 / 고객지원)와 하위 메뉴는 `tools/build_sian_4.py`의 MENU. 서브 화면은 아직 없어 모든 하위 메뉴 · 더보기 · 사례 링크는 `data-soon`

## 시안 18 — 동해산업진흥원

| 메뉴 | 하위메뉴 | 파일 | 내용 | 이동 |
|---|---|---|---|---|
| 메인 | - | `jsp/sian_18/index.jsp` | 벤토 비주얼(통합검색 · 마감 임박) · 바로가기 · 사업공고 현황표(상태 칩 거르기) · 기업지원사업 아코디언 · 지원 현황 · 교육 · 행사 미리보기 · 입주기업 · 알림마당 탭 · 신청 절차 · 상담 띠 · 관련기관 | 바로가기 사업공고 → `#biz`, 교육 · 행사 → `#edu`, 입주기업 → `#tenant` |
| 컴포넌트 모음 | - | `jsp/sian_18/ui.jsp` | 버튼 · 상태 칩 · 탭 · 폼 칸(사업자등록번호 검사) · 체크 · 토스트 | - |

- 메뉴(진흥원 소개 / 기업지원사업 / 사업공고 / 교육 · 행사 / 입주기업 / 알림마당 / 마이페이지)와 하위 메뉴는 `tools/build_sian_18.py`의 MENU. 서브 화면은 아직 없어 하위 메뉴 · 더보기 · 공고 · 교육 링크는 `data-soon`

---

# 옮겨 온 시안 5~17 (`C:\DEV\sian` 1~13)

새 페이지를 만들면 반드시 여기에 추가한다.

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/index.jsp | 시안 목록 (테스트 첫 화면) | - | 각 시안 메인 · 컴포넌트 모음으로 이동 |

---

## 시안 5 — 한결시민지원원 (공공기관 톤)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_5/index.jsp | 메인 | home | 헤더 GNB · 바로가기 · 카드 · 더보기 → 모두 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_5/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

### 메인 구성 (위에서부터)

1. 메인 비주얼 — 전체 폭 3장 슬라이드 (페이드, 5.6초 자동 넘김, 이전 · 정지 · 다음)
2. 바로가기 — 시설 예약 · 장비 예약 · 예약 확인 · 이용 안내 · 자주 묻는 질문 · 오시는 길
3. 시설 · 장비 예약 (네이비) — 시설/장비 탭 + 카드 슬라이드
4. 한결 커뮤니티 — 공지사항/자료실 탭 카드 4개 + 교육 · 행사 달력(월 이동, 오늘, 이달 주요 일정)
5. 언론에 비친 한결 — 언론보도 카드 슬라이드

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_5/include/header.jsp | 본문 바로가기, 유틸리티 바(관련 사이트 · 로그인 · 회원가입), 로고, GNB 드롭다운(기관소개 · 시설·장비 예약 · 커뮤니티 · 아카이브 · 마이페이지), 통합검색, 전체메뉴(모바일 메뉴) |
| jsp/sian_5/include/footer.jsp | 관련기관 롤링 배너(이전 · 정지 · 다음) + 어두운 푸터(주소 · 대표전화 · 정책 링크) + 맨 위로 버튼 |

### 메인 상태 확인

목록 영역(시설 · 장비 · 공지 · 자료실 · 언론보도)의 상태는 쿼리스트링으로 확인한다.

- `sian_5/index.jsp?state=loading` — 스켈레톤 유지
- `sian_5/index.jsp?state=empty` — 빈 목록 안내
- `sian_5/index.jsp?state=error` — 오류 안내 + 다시 불러오기

### 서브 화면 (jsp/sian_5/<메뉴>/<하위메뉴>/*.jsp · 공통 틀 css/sian_5/sub.css)

모든 서브 화면: 남색 머리(현재 위치 · 제목 · 인쇄 · 주소 복사) → 같은 메뉴 탭(.lnb) → 본문. 상태 확인: 목록 화면에 `?state=loading | empty | error`.
파일 이름: 목록 `…List` · 상세 `…Detail` · 작성/수정/신청 `…Form`. 화면 전용 js는 `js/sian_5/` 아래 같은 경로 · 같은 이름.

| 메뉴 | 하위메뉴 | 파일 (jsp/sian_5/…) | 내용 · 이동 |
|---|---|---|---|
| 기관소개 | 기관 소개 | `about/intro/about.jsp` | 인사말 · 하는 일 · 연혁 · 조직 |
| | 오시는 길 | `about/location/location.jsp` | 약도 · 주소 복사 · 교통 · 층별 안내 |
| 시설 · 장비 예약 | 시설 예약 | `reserve/facility/facilityList.jsp` | 분류 칩 · 인원 · 예약 가능만 · 정렬 → 카드 → facilityDetail |
| | | `reserve/facility/facilityDetail.jsp``?id=` | 사진 · 정보 · 설비 → 날짜 띠 + 시간 칸 → facilityForm |
| | | `reserve/facility/facilityForm.jsp``?id=&date=&h=` | 3단계: 확인 → 신청 정보(검사 · 감면 요금) → 완료 → myFacilityList |
| | 장비 예약 | `reserve/equipment/equipmentList.jsp` | 분류 칩 · 빌릴 수 있는 것만 → equipmentDetail |
| | | `reserve/equipment/equipmentDetail.jsp``?id=` | 정보 · 구성품 표 · 받는 날 · 수량 → 확인 창 → 신청 |
| | 이용 안내 | `reserve/guide/guide.jsp` | 예약 절차 · 운영 시간 · 감면 · 요금표 · 취소 규정 · 문의 |
| 커뮤니티 | 공지사항 | `community/notice/noticeList.jsp` | 고정 공지 · 검색(찾은 말 강조) · 쪽 번호 → noticeDetail |
| | | `community/notice/noticeDetail.jsp``?id=` | 본문 · 표 · 첨부(내려받기 아이콘 + 파일명 + 크기) · 이전/다음 글 |
| | 언론보도 | `community/press/pressList.jsp` | 사진 + 언론사 목록 · 검색 (원문은 새 창, 시안: 알림) |
| | Q&A | `community/qna/qnaList.jsp` | 답변 상태 · 비밀글(작성자만) → qnaDetail · qnaForm |
| | | `community/qna/qnaDetail.jsp``?id=` | 질문 + 답변 · 이전/다음 글 |
| | | `community/qna/qnaForm.jsp` | 분류 · 제목 · 내용 · 첨부 · 비밀글 · 동의 |
| | FAQ | `community/faq/faqList.jsp` | 분류 칩 · 검색 → 아코디언 |
| 아카이브 | 영상 | `archive/video/videoList.jsp` | 분류 칩 · 큰 보기 창 |
| | 이미지 | `archive/gallery/galleryList.jsp` | 사진 묶음(큰 보기 창, ← → 넘김) |
| | 자료집 | `archive/book/bookList.jsp` | 분류 칩 · 내려받기 · 미리보기 |
| 마이페이지 | 시설 예약 내역 | `mypage/facility/myFacilityList.jsp` | 회원 요약 · 상태 칩 · 내역 표 · 예약 취소(빨간 버튼 → 확인 창) |
| | 장비 예약 내역 | `mypage/equipment/myEquipmentList.jsp` | 상태 칩 · 내역 표 · 하루 연장 · 예약 취소 |
| | 내 정보 수정 | `mypage/info/myInfoForm.jsp` | 비밀번호 재확인 → 정보 수정 · 되돌리기 · 탈퇴 영역(빨간 버튼 → 확인 창) |
| 회원 | 로그인 | `member/login/login.jsp` | 아이디 저장 · Caps Lock 알림 |
| | 회원가입 | `member/join/joinForm.jsp` | 3단계 가입(약관 · 중복 확인 · 비밀번호 세기) |
| | 아이디 · 비밀번호 찾기 | `member/find/find.jsp``?tab=pw` | 탭 · 결과 안내 |
| 이용 도움 | 통합검색 | `help/search/searchList.jsp``?q=` | 시설 · 장비 · 공지 · FAQ · 자료집 묶음 결과 |
| | 사이트맵 | `help/sitemap/sitemap.jsp` | 전체 메뉴 |
| | 이용약관 · 정책 | `help/policy/policy.jsp``?tab=terms·email` | 개인정보처리방침 · 이용약관 · 이메일무단수집거부 |

- 가상 회원: `MOCK.me` (김한결). 마이페이지 · 로그인 후 이동은 이 회원 기준.
- 큰 보기 창 `include/lightbox.jsp`, 확인 창 `include/confirm.jsp` — 필요한 화면만 include.

## 시안 6 — 한결 AI 교육센터 (밝고 친근한 톤 · 그린)

디자인 기준: `DESIGN-sian_6.md` (Hangyeol Sprout) → `css/sian_6/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_6/index.jsp | 메인 | home | GNB의 모집 과정 · 온라인 신청 · 교육 일정 · 수료생 후기 → 같은 페이지 섹션(#courses · #apply · #schedule · #reviews), 나머지 메뉴 · 카드 상세 · 더보기 → "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_6/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

### 메인 구성 (위에서부터)

1. 메인 비주얼 — 민트 바탕 2단(문구 + 둥근 사진 + 노란 개강 칩) 3장 페이드 슬라이드, 6초 자동 넘김, 이전 · 정지 · 다음
2. 바로가기 — 과정 찾기 · 수강 신청 · 내 강의실 · 수료증 발급 · 노트북 대여 · 자주 묻는 질문
3. 지금 모집 중인 과정 — 수준 필터(전체/입문/활용/실무, 개수 표시) + 찜한 과정만 보기 + 과정 카드 슬라이드(D-day, 정원 막대, 찜, 신청하기/대기 신청)
4. 수강 신청 (숲색) — 신청 절차 4단계 + 빠른 신청 폼(과정 · 이름 · 휴대전화 · 거주 구분 · 동의). 검증 오류 표시, 제출하면 접수 완료 화면(접수 번호), 정원 찬 과정은 대기 접수
5. 교육 일정 · 센터 소식 (연한 배경) — 달력(월 이동 · 오늘 · 이달 주요 일정) + 공지 목록 5건 + FAQ 아코디언
6. 수료생 후기 — 왼쪽 제목 · 이전/다음, 오른쪽 후기 카드 슬라이드

### 저장되는 상태 (localStorage)

- `sian6.savedCourses` — 찜한 과정 id 목록 (하트 버튼, "찜한 과정만" 필터)
- `sian6.applications` — 신청 내역. 신청한 과정 카드는 "신청 완료"로 바뀌고, 같은 과정을 다시 신청하면 오류 안내

### 메인 상태 확인

과정 · 공지 · 후기 목록의 상태는 쿼리스트링으로 확인한다.

- `sian_6/index.jsp?state=loading` — 스켈레톤 유지
- `sian_6/index.jsp?state=empty` — 빈 목록 안내
- `sian_6/index.jsp?state=error` — 오류 안내 + 다시 불러오기

### 아직 없는 화면 (만들 순서 제안)

과정 상세 → 전체 과정 목록 → 신청 확인 · 취소 → 내 강의실 · 수료증 발급 → 공지사항 · FAQ · Q&A → 센터 소개 · 오시는 길 → 로그인 · 회원가입 → 이용약관 · 개인정보처리방침

---

### 서브 화면 (jsp/sian_6/<메뉴>/<하위메뉴>/*.jsp · 공통 틀 css/sian_6/sub.css)

모든 서브 화면: 민트 머리(현재 위치 · 제목 · 인쇄 · 주소 복사) → 왼쪽 옆 메뉴(.snb, 1024px 이하는 위쪽 알약 줄) + 본문. 상태 확인: 목록 화면에 `?state=loading | empty | error`.
파일 이름: 목록 `…List` · 상세 `…Detail` · 작성/신청 `…Form`. 화면 전용 js는 `js/sian_6/` 아래 같은 경로 · 같은 이름. 메뉴 순서: 센터소개 맨 앞, 내 강의실 맨 뒤.

| 메뉴 | 하위메뉴 | 파일 (jsp/sian_6/…) | 내용 · 이동 |
|---|---|---|---|
| 센터소개 | 센터 소개 · 강사진 | `about/intro/about.jsp` | 인사말 · 하는 일 · 강사진 · 걸어온 길 |
| | 교육장 · 오시는 길 | `about/location/location.jsp` | 약도 · 주소 복사 · 교통 · 층별 안내 |
| 교육과정 | 전체 과정 | `course/course/courseList.jsp``?st=open·soon·end·all` | 접수 상태 칩 · 수준 · 대상 · 찜만 · 검색 → 카드 → courseDetail |
| | | `course/course/courseDetail.jsp``?id=` | 사진 · 일정 · 좌석 · 찜 · 신청 / 소개 · 회차별 내용 · 강사 · 유의 사항 |
| | 찾아가는 교육 | `course/visit/visitForm.jsp` | 프로그램 카드 · 진행 순서 · 단체 신청서 → 완료 |
| 수강신청 | 온라인 신청 | `apply/apply/applyForm.jsp``?id=` | 3단계: 과정 고르기 → 신청서(약관) → 완료 (대기 접수 포함) |
| | 신청 확인 · 취소 | `apply/check/applyList.jsp` | 이름 · 휴대전화 조회 → 신청 표 → 신청 취소(빨간 확인 창) |
| | 수강 자격 · 선정 기준 | `apply/guide/guide.jsp` | 자격 표 · 선정 순서 · 우선 대상 · 수료 · 취소 규칙 |
| 학습지원 | 교육 일정 | `learn/schedule/scheduleList.jsp` | 월 달력 + 다가오는 일정 · 구분 칩 |
| | 수료증 발급 | `learn/cert/certList.jsp` | 수료 기록 · 미리보기 창 · PDF 받기 · 진위 확인 |
| | 노트북 대여 | `learn/laptop/laptopForm.jsp` | 남은 대수 · 대여 신청서 → 완료 |
| 커뮤니티 | 공지사항 | `community/notice/noticeList.jsp` | 고정 공지 · 분류 칩 · 검색 → noticeDetail |
| | | `community/notice/noticeDetail.jsp``?id=` | 본문 · 표 · 첨부(내려받기 아이콘 + 파일명 + 크기) · 이전/다음 글 |
| | 수료생 후기 | `community/review/reviewList.jsp` | 만족도 요약 · 대상별 칩 → reviewDetail |
| | | `community/review/reviewDetail.jsp``?id=` | 인용 · 본문 · 들은 과정 · 이전/다음 후기 |
| | 자주 묻는 질문 | `community/faq/faqList.jsp` | 검색(찾은 말 강조) · 분류 칩 → 아코디언 |
| | Q&A | `community/qna/qnaList.jsp` / `community/qna/qnaDetail.jsp``?id=` / `community/qna/qnaForm.jsp` | 답변 상태 · 비밀글 / 질문 + 답변 / 분류 · 내용 · 첨부 · 공개 여부 · 동의 |
| 회원 | 로그인 · 회원가입 · 찾기 | `member/login/login.jsp` / `member/join/joinForm.jsp` / `member/find/find.jsp``?tab=pw` | 아이디 저장 / 3단계 가입 / 탭 |
| 이용 도움 | 통합검색 · 사이트맵 · 정책 | `help/search/searchList.jsp``?q=` / `help/sitemap/sitemap.jsp` / `help/policy/policy.jsp``?tab=terms·cctv` | 묶음 결과 / 전체 메뉴 / 정책 탭 |
| 내 강의실 | 수강 현황 | `mypage/course/myCourseList.jsp` | 회원 요약 · 상태 칩 · 과정 카드(출석 · 자료 · 수료증 · 신청 취소) |
| | 내 정보 수정 | `mypage/info/myInfoForm.jsp` | 비밀번호 재확인 → 정보 수정 · 탈퇴 영역(빨간 버튼) |

- 가상 회원: `MOCK.me` (윤서진). 신청 내역은 이 브라우저의 App.store(`sian6.applications`)에 저장.
- 확인 창 `include/confirm.jsp` — 취소 · 탈퇴 화면만 include.

## 시안 7 — 한빛AX혁신센터 (벤토 대시보드 · 제조 AX 지원센터)

디자인 기준: `DESIGN-sian_7.md` (Hanbit Bento) → `css/sian_7/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_7/index.jsp | 메인 | home | GNB → #finder · #notice · #datasets · #stories, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_7/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 벤토 히어로 — 소개 · 검색 / 접수 중 + 실시간 마감 카운트다운 / 데이터 추이 / 정확도 링 / 참여기업 점 / 흐르는 산업 띠(정지)
2. 맞춤 사업 찾기 — 단계 4개(라디오) → 추천 지원사업
3. 사업공고 — 목록형, 마감 임박순/최신순 + 상태 칩
4. 데이터셋 카탈로그 — 산업 필터 + 미니 추이 그래프
5. 도입 기업 이야기 — 한 장씩 슬라이드
6. 상담 띠
- 상태 확인(공고 · 데이터셋 · 이야기): `sian_7/index.jsp?state=loading | empty | error`

---

## 시안 8 — 새봄창업타운 (따뜻한 동네 · 창업 공간)

디자인 기준: `DESIGN-sian_8.md` (Saebom Village) → `css/sian_8/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_8/index.jsp | 메인 | home | GNB → #floors · #plans · #perks · #events · #faq, "입주 상담" → 상담 창, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_8/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 히어로 — 아치형 사진 · 원형 사진 · 회전 배지
2. 층별 안내 — 아이소메트릭 건물(층 클릭) ↔ 층 탭 ↔ 내용
3. 입주 요금 — 월 / 1년 약정 전환 + 요금제별 상담
4. 입주 혜택 · 5. 이번 달 모임(참가 신청 · 남은 좌석) · 6. FAQ
- 상태 확인(모임): `sian_8/index.jsp?state=loading | empty | error`

---

## 시안 9 — 프로토랩 (설계도 · 시제품 제작)

디자인 기준: `DESIGN-sian_9.md` (Protolab Blueprint) → `css/sian_9/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_9/index.jsp | 메인 | home | GNB → #quote · #process · #flow · #cases · #store, 견적함 · 정식 견적 요청 → 견적 창, 도면 업로드 → #upload, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_9/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 히어로 + 즉시 견적 계산기
2. 공정 비교 (→ 계산기로 이동)
3. 제작 사례 (분류 필터)
4. 진행 방식 (스크롤 진행선)
5. 장비 스토어 (비교 서랍)
6. 도면 끌어다 놓기 → 정식 견적 요청 창
- 상태 확인(제작 사례): `sian_9/index.jsp?state=loading | empty | error`

---

## 시안 10 — 누리골목 (골목 지도 · 지역 상권 · 소상공인)

디자인 기준: `DESIGN-sian_10.md` (Nuri Alley) → `css/sian_10/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_10/index.jsp | 메인 | home | GNB · 아래 탭 바 → #map · #analysis · #programs · #events · #coupons · #board, 헤더 검색 → 메인 가게 찾기, 지도 요약 "상권 분석" → 같은 골목 탭, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_10/ui.jsp | 컴포넌트 모음 | ui | 상권 지도 · 상권 분석 · 지원사업 표 · 행사 카드 · 쿠폰 · 게시판을 home.css 없이 불러 본 화면 |

1. 가게 찾기 + 상권 지도 (핀 → 골목 요약, 검색 결과 골목 핀 강조)
2. 골목별 상권 분석 (탭 · 시간대 방문 표 · 업종 구성)
3. 소상공인 지원사업 (구분 칩 · D-day 표)
4. 골목 축제 · 장터 (카드 슬라이드)
5. 동네 쿠폰 (받기 · 취소, 기기에 저장)
6. 공지 · 자료실 탭 + 사장님 상담 창구
- 상태 확인(지원사업 · 행사 · 쿠폰 · 게시판): `sian_10/index.jsp?state=loading | empty | error`

---

## 시안 11 — 온누리청년정책센터 A "청람 길잡이" (청년 정책 플랫폼 · 정보형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_11/index.jsp | 메인 | home | GNB · 바로가기 · 표 · 카드 → 같은 화면 섹션(#finder · #fields · #programs · #spaces · #board) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_11/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 배지 · 정책 표 · 지원사업 카드 · 공간 예약 표 · 마감 목록 · 게시판 · 달력 (home.css 없이) |

### 메인 구성 (위에서부터)
1. 맞춤 정책 찾기(나이 · 사는 곳 · 관심 분야 → 신청 가능 건수) + 이번 주 마감 상자 + 바로가기 6칸
2. 분야별 정책 — 세로 탭 + 표 (맞춤 찾기 "결과 목록 보기"를 누르면 조건이 표에 적용, "조건 지우기")
3. 지원사업 모집 — 카드 슬라이드 (Kit.initSliders, 네모 점)
4. 청년공간 오늘 예약 현황 표 (가능 · 1자리 · 마감)
5. 소통마당(공지 · 행사 · 자료실 탭) + 정책 달력

### 공통 (include)
| 파일 | 내용 |
|---|---|
| jsp/sian_11/include/header.jsp | 본문 바로가기, 로고, GNB(기관소개 · 청년정책 · 지원사업 · 청년공간 · 소통마당 · 자료실 · 마이페이지) 작은 카드 하위 메뉴, 로그인 · 회원가입, 통합검색 창, 전체메뉴(왼쪽 서랍) |
| jsp/sian_11/include/footer.jsp | 협력기관 롤링 띠, 정책 링크 · 관련 사이트 선택, 기관 정보 · SNS, 맨 위로(TOP), 시안 목록 버튼 |

### 메인 상태 확인
- `?state=loading` · `?state=empty` · `?state=error` — 정책 표 · 지원사업 슬라이드 · 공간 예약 표 · 게시판

---

## 시안 12 — 온누리청년정책센터 B "초록 청년살이" (청년 정책 플랫폼 · 생활형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_12/index.jsp | 메인 | home | GNB · 슬라이드 버튼 · 카드 → 같은 화면 섹션(#spaces · #week · #programs · #stories · #notice) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_12/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 사진 슬라이드 · 공간 카드 · 요일 탭 · 지원사업 카드/줄 · 소식 · 공지 · 자주 찾는 서비스 (home.css 없이) |

### 메인 구성 (위에서부터)
1. 사진 슬라이드(페이드 · 6초 자동 · 정지) + 자주 찾는 서비스 6칸
2. 청년공간 — 사진 카드 슬라이드 (Kit.initSliders, 굵은 칸 막대)
3. 이번 주 프로그램 — 요일 탭 7개 → 그날 프로그램 (신청 · 마감 임박 · 마감)
4. 지원사업 — 가장 급한 사업 큰 카드 + 나머지 줄 목록
5. 정책 소식(카드뉴스 3장) + 공지사항

### 공통 (include)
| 파일 | 내용 |
|---|---|
| jsp/sian_12/include/header.jsp | 본문 바로가기, 공지 줄 · 센터 소개 · 로그인 · 회원가입, 로고, 메가 메뉴 GNB, 검색 시트, 전체메뉴(오른쪽 넓은 판) |
| jsp/sian_12/include/footer.jsp | 협력기관 슬라이드, 대표 전화 · SNS · 관련 사이트 펼침, 기관 정보 · 정책 링크, 맨 위로, 시안 목록 버튼 |

### 메인 상태 확인
- `?state=loading` · `?state=empty` · `?state=error` — 공간 · 협력기관 슬라이드 · 지원사업 · 소식 · 공지

---

## 시안 13 — 한빛시 청년창업지원센터 A "남색 공고판" (청년 창업 지원 · 공고 · 일정 중심)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_13/index.jsp | 메인 | home | GNB · 바로가기 · 달력 일정 · 표 → 같은 화면 섹션(#biz · #edu · #rsv · #news) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_13/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 상태 배지 · 칩 · 탭 · 선택 상자 · 마감 달력 · 공고 표 · 교육 카드 · 예약 현황 표 · 소식 · 첨부 · 행사 (home.css 없이) |

### 메인 구성 (위에서부터)

1. 비주얼 — 왼쪽 소개 글 + 가장 빠른 마감 한 줄, 오른쪽 마감 · 행사 달력(달 이동, 날짜 누르면 그날 일정)
2. 바로가기 6칸 — 비주얼 아래에 걸친 흰 판
3. 사업 공고 — 상태 칩(전체 · 접수 중 · 마감 임박 · 접수 예정 · 마감) + 표(좁은 화면은 카드)
4. 교육과정 (남색) — 왼쪽 분야 목록 + 오른쪽 카드 슬라이드(차오르는 막대)
5. 공간 예약 현황 — 날짜 탭(오늘 · 내일 · 모레) + 공간 × 시간 표
6. 센터 소식(공지 │ 자료실 탭, 첨부 버튼) + 12월 행사 일정

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_13/include/header.jsp | 본문 바로가기, 로고, 번호 붙은 GNB + 떨어지는 하위 판, 검색 버튼 · 로그인 · 회원가입 · 전체 메뉴(가운데 사이트맵 창), 통합검색 띠 |
| jsp/sian_13/include/footer.jsp | 관련기관 두 줄 흐름 + 정지, 사이트맵 6열 · 상담 창구 · 정책 링크 · 주소, 맨 위로(위로 알약), 시안 목록 버튼 |

---

## 시안 14 — 한빛시 청년창업지원센터 B "청록 창업 계단" (청년 창업 지원 · 단계별 안내 중심)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_14/index.jsp | 메인 | home | GNB · 카드 · 링크 → 같은 화면 섹션(#biz · #edu · #space · #news · #faq) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_14/ui.jsp | 컴포넌트 모음 | ui | 버튼 · D-day · 탭 · 접수 중 카드 · 공고 타임라인 · 계단 탭 · 교육 사진 카드 · 공간 칸 · 소식 카드 · FAQ (home.css 없이) |

### 메인 구성 (위에서부터)

1. 비주얼 — 어두운 사진 전체 폭(투명 헤더가 위에 얹힘) + 큰 글자 + 통합검색 칸, 아래 "지금 접수 중인 공고" 카드 3장
2. 창업 단계별 지원 찾기 — 계단 모양 탭(예비창업자 · 창업 1년 미만 · 창업 1~3년) → 지원사업 · 교육 · 공간 · 상담 추천
3. 사업 공고 — 가로선 위 상태 원 타임라인 4칸 (좁은 화면은 세로)
4. 교육과정 (짙은 청록) — 왼쪽 머리 + 오른쪽 사진 카드 슬라이드(세로 눈금)
5. 회의실 · 스튜디오 예약 — 누르면 펼쳐지는 공간 사진 칸 4개
6. 센터 소식(공지 │ 자료실 카드 2×2, 첫 카드만 청록) + 자주 묻는 질문 아코디언

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_14/include/header.jsp | 본문 바로가기, 로고, GNB + 전체 폭 하위 판, 검색 · 로그인 · 전체 메뉴(전체 화면 2단 사이트맵), 가운데 검색 창 |
| jsp/sian_14/include/footer.jsp | 관련기관 슬라이드 + 알약 ‹ ❚❚ ›, 둥근 짙은 청록 판(대표 전화 · 주소 상자 · 정책 링크 · 계단 장식), 맨 위로(세로 알약), 시안 목록 버튼 |

---

## 시안 15 — 한빛시 생활문화재단 A "와인 막 문화 월보" (생활문화 · 매거진형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_15/index.jsp | 메인 | home | 메뉴 · 바로가기 중 메인에 있는 칸은 같은 화면 안 이동(#shows #cal #exhi #course #mag #review #rent #news), 나머지는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_15/ui.jsp | 컴포넌트 모음 | ui | 메인 조각을 home.css 없이 불러 본 화면 |

### 메인 구성 (위에서부터)

1. 표지 — 왼쪽 큰 사진(7) + 오른쪽 명조 제목 · "12월의 무대" 3편 (올리거나 포커스하면 표지 사진 · 날짜가 바뀜)
2. 바로가기 — 번호 붙은 목차 6칸, 표지 아래로 걸침
3. 12월 공연 예매 — 왼쪽 세로 머리(센터 거르기 칩) + 오른쪽 큰 날짜 숫자 줄 (예매 중 · 마감 임박 D-n · 매진)
4. 재단 행사 달력 (짙은 와인) — 월 달력(11월–1월, 화살표 키) + 고른 날 행사 목록, 공연 ■ 전시 ● 강좌 ▲ 행사 ○
5. 전시 안내 — 큰 사진에 글 상자가 겹침 + 오른쪽으로 밀린 작은 전시 2줄
6. 문화강좌 — 분야 칩 + 왼쪽 줄 목록 / 오른쪽 미리보기(강사 · 일정 · 수강료 · 남은 자리)
7. 문화 매거진 — 큰 칸 1 + 사진 칸 2 + 글 칸 1 모자이크
8. 시민 후기 — 좁은 폭 큰 인용 슬라이드 (메인의 유일한 슬라이드)
9. 두 색 나눔 — 왼쪽 짙은 칸 "오늘 대관 가능한 공간"(센터별 빈 공간 수) / 오른쪽 공지사항

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_15/include/header.jsp | 본문 바로가기, 날짜 · 계정 줄, 가운데 제호 + 문의 전화 + 검색 · 전체 메뉴, 칸 메가 메뉴(재단소개 → 마이페이지), 오른쪽 서랍, 위에서 내려오는 검색 판 |
| jsp/sian_15/include/footer.jsp | 관련기관 칸 표, 정책 링크 · 재단 정보 · 센터 3곳 연락처 표, 맨 위로, 시안 목록 버튼 |

### 메인 상태 확인

`index.jsp?state=loading` · `?state=empty` · `?state=error` — 공연 · 전시 · 강좌 · 매거진 · 후기 · 대관 · 공지 목록이 스켈레톤 / 빈 목록 / 오류 + 다시 불러오기로 바뀜

---

## 시안 16 — 한빛시 생활문화재단 B "보라 동네 문화지도" (생활문화 · 지도 · 공간형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_16/index.jsp | 메인 | home | 메인에 있는 칸은 같은 화면 안 이동(#map #week #shows #rsv #course #news #review), 나머지는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_16/ui.jsp | 컴포넌트 모음 | ui | 메인 조각을 home.css 없이 불러 본 화면 |

### 메인 구성 (위에서부터)

1. 지도 비주얼 — 왼쪽 제목 + 센터 카드(전체면 3곳 요약, 고르면 운영 · 주소 · 숫자 3칸), 오른쪽 동네 약도 + 센터 핀 3개
2. 바로가기 — 흰 둥근 판 6칸(첫 칸 보라), 지도 아래로 걸침
3. 주간 행사 일정 — 주 고르기 알약 4개 + 요일 7칸 타임라인 (1024 이하 세로)
4. 12월 공연 예매 현황 (짙은 보라) — 표: 공연 · 날짜 · 센터 · 남은 좌석 막대 · 예매 상태 · 예매 버튼
5. 층 도면에서 공간 고르기 — 센터 · 층 고르기 + 도면 위 방 버튼(대관 가능 / 오늘 마감 빗금 / 통로) + 방 정보(넓이 · 정원 · 요금 · 비치 · 오늘 빈 시간 · 신청)
6. 문화강좌 — 분야 탭 + 사진 · 강좌 목록 넓은 판
7. 소식 — 왼쪽 공지 목록 + 오른쪽 매거진 카드 슬라이드 (메인의 유일한 카드 슬라이드)
8. 시민 후기 — 가로로 흐르는 글 띠 + "흐름 멈추기" 버튼

### 센터 거르기 (사이트 전체)

- 헤더 위 줄 "센터 전체 · 한빛 · 은하강 · 솔뫼"와 지도 핀이 같은 값을 쓴다 → `App.store('s12_center')`에 저장, 다른 화면에서도 유지
- 바꾸면 센터 카드 · 주간 일정 · 공연 현황 표 · 층 도면(센터) · 강좌 목록이 그 센터 기준으로 다시 그려짐

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_16/include/header.jsp | 본문 바로가기, 센터 고르기 줄 · 운영 안내 · 로그인, 로고 · 메뉴(재단소개 → 마이페이지) · 아래 가로 띠 하위 메뉴, 검색 · 메뉴 버튼 → 위에서 내려오는 시트(검색 + 사이트맵) |
| jsp/sian_16/include/footer.jsp | 관련기관 알약 롤링 + ‹ ❚❚ ›, 센터 3곳 카드 띠, 짙은 보라 판(재단 정보 · 정책 링크 · 길 장식), 맨 위로, 시안 목록 버튼 |

### 메인 상태 확인

`index.jsp?state=loading|empty|error` — 공연 현황 표 · 공지 · 매거진 목록

---

## 시안 17 — 상권닥터 "이끼색 상권 진찰판" (포털 · 검색형, 화면설계서 ver3.0)

| 설계서 번호 | 파일 | 화면 | data-page | 이동 |
|---|---|---|---|---|
| S-01 | jsp/sian_17/index.jsp | 메인 | home | 통합 검색 → S-13(전체) · S-03(프랜차이즈) · S-02(부동산) · 매물번호는 S-05 바로 |
| — | jsp/sian_17/ui.jsp | 컴포넌트 모음 | ui | 메인 · 서브 조각을 main.css 없이 불러 본 화면 |
| S-02 | jsp/sian_17/realestate/list/realestateList.jsp | 부동산 목록 · 지도 | realestate | `?type=` `?q=` · 핀 → S-05 `?kind=re` · 「지도로 찾기」 → S-14 |
| S-03 | jsp/sian_17/franchise/category/categoryList.jsp | 프랜차이즈 · 업종으로 찾기 | franchise | `?cate=` `?q=` · 카드 → S-05 `?kind=fr|new` |
| S-04 | jsp/sian_17/franchise/brand/brandList.jsp | 프랜차이즈 · 브랜드로 찾기 | brand | `?brand=` (순위 · 검색 결과 더보기에서) |
| S-05 | jsp/sian_17/item/detail/itemDetail.jsp | 매물 상세 | detail | `?kind=fr|new|re&id=` · 진단받기 → S-08 `?type=diag&no=` · 상권리포트 창 → S-08 |
| S-07 | jsp/sian_17/item/register/registerForm.jsp | 매물 등록하기 | register | 접수 완료 → 「매물 하나 더 등록하기」 · 「메인으로」 |
| S-08 | jsp/sian_17/consult/apply/consultForm.jsp | 상담문의 | consult | `?type=diag|buy|sell&no=` · 양도 희망 접수 후 → S-07 |
| S-09 | jsp/sian_17/review/list/reviewList.jsp | 창업후기 목록 | review | `?tab=review|report` · 카드 → 상세 |
| S-09 | jsp/sian_17/review/list/reviewDetail.jsp | 후기 · 전문가 진단 상세 | review | `?id=` (후기 1~12, 리포트 101~104) · 비슷한 매물 → S-03 · 상담 신청 → S-08 |
| S-12 | jsp/sian_17/about/intro/about.jsp | 소개 · FAQ · 제휴 · 약관 | about | `#intro #faq #partner #terms #privacy` (푸터 링크) |
| S-13 | jsp/sian_17/search/result/searchResult.jsp | 통합 검색 결과 | search | `?q=` · 더보기 → S-04 `?brand=` / S-02 · 지도로 보기 → S-14 |
| S-14 | jsp/sian_17/map/search/mapSearch.jsp | 지도로 찾기 (전체 화면) | map | ✕ → 이전 화면(없으면 메인) · 부동산 핀 → S-05 |

- 폐지 · 삭제(만들지 않음): S-06 가게 내놓기(→ S-08 양도 희망), S-10 로그인 · 회원가입, S-11 마이페이지
- 연결 주소 회신 대기(누르면 안내 토스트 `data-wait`): 건물관리 배너, 인스타그램 · 블로그, 문자 상담 번호

### 메인 구성 (설계서 S-01 순서)

1. 통합 검색 (2번) — 짙은 이끼 판, [전체 · 프랜차이즈 · 부동산] 탭에 따라 예시 칩이 바뀜, 빈 검색은 오류 문장, 매물번호(A9)는 상세로 간다는 안내
2. 주간 조회 순위 (3번) — 한 줄 3초 넘김 · 정지 · ▾ 1~8위 레이어 · 집계 기간, 검색 판 아래 끝에 걸침
3. 매물 내놓기 입구 (4번) — 좁은 제목 칸 + 두 길(간편 상담 → S-08 ?type=sell / 직접 등록 → S-07)
4. 매물 바로가기 (5 · 6번) — PC 두 상자(프랜차이즈 11칸 · 부동산 10칸), 768 이하 탭
5. 추천 매물 (7 · 8 · 9번) — 왼쪽 세로 머리(따라옴) + 프랜차이즈 추천 4(상가모아형) → 부동산 추천 4
6. 최신 매물 (10번) — 종류 탭, 대표 카드 하나 + 줄 세 개, 전체 보기 주소가 탭에 따라 S-03 / S-02
7. 건물관리 배너 (12번) — 연결 주소 회신 대기
8. 창업후기 (11번) — 4개씩 5초 넘김(유일한 카드 슬라이드), 올리면 멈춤, ‹ ❚❚ ›, 시간이 차오르는 칸

### 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_17/include/head.jsp | Pretendard · IBM Plex Sans KR · boxicons · Swiper, layout → common → sian-tools, JS 순서 |
| jsp/sian_17/include/header.jsp | 띠 공지, 한 줄 헤더(줄어듦) · 프랜차이즈 하위 카드 · 대표 전화 · 지도로 찾기 · 매물 등록하기, 오른쪽 서랍 메뉴(검색 포함) |
| jsp/sian_17/include/footer.jsp | 빠른 메뉴(찜 · 최근 본 레이어, TOP), 짙은 이끼 푸터(링크 · 큰 대표 전화 · 법정 표시 · SNS), 시안 목록 버튼 |

### 메인 상태 확인

`?state=loading|empty|error` — 메인(추천 · 최신), S-02 · S-03 · S-04 · S-09 · S-14 목록

### 설계서 대조표 (S-01)

| 설계서 번호 | 항목 | 시안 요소 | 있음 |
|---|---|---|---|
| 1 | 띠 공지 | `.top_notice` | 있음 |
| 2 | 통합 검색 · 대상 탭 · 탭별 예시 · 1~50자 | `#mv_search` `.mv_tabs` `[data-ex]` `maxlength=50` | 있음 |
| 3 | 주간 조회 순위 한 줄 · ▾ 레이어 · 집계 기간 · 변동 | `.rank_bar` `.rank_all` `.rank_date` `.rank_move` | 있음 |
| 4 | 매물 내놓기 두 길 | `.main_sell .sell_link` | 있음 |
| 5 | 프랜차이즈 업종 10분류 + 전체 | `[data-cate="franchise"]` | 있음 |
| 6 | 부동산 매물 유형 9 + 전체 | `[data-cate="realestate"]` | 있음 |
| 7 | 추천 두 묶음 · 안내 문구 · 전체 보기 | `.main_rec .rec_group` | 있음 |
| 8 | 프랜차이즈 카드 (권리금 → 헤드라인 → [번호] 시 \| 업종) | `UI.frCard` | 있음 |
| 9 | 부동산 카드 (유형 · 거래 · 제목 · 가격 · 지역 · 면적 · 층) | `UI.reCard` | 있음 |
| 10 | 최신 매물 종류 탭 · NEW · 종류 라벨 | `.main_new` | 있음 |
| 11 | 창업후기 4개씩 · 5초 · 멈춤 · ‹ › | `#rv_slide` `.slide_ctrl` | 있음 |
| 12 | 건물관리 배너 (새 창) | `.main_banner` | 있음 (주소 회신 대기 → 준비 중) |
| C1 · C2 · C3 · C9 | 대메뉴 · 대표 전화 · 매물 등록 · 지도로 찾기 | `header.jsp` | 있음 |
| C6 · C7 | 법정 표시 · 링크 · SNS | `footer.jsp` | 있음 |
| C8 | 빠른 메뉴 찜 · 최근 본 (이 기기 저장) · TOP | `.quick_wrap` | 있음 |

### 서브 화면 설계서 대조 (요약)

| 화면 | 설계서 번호 → 시안 요소 | 없음 |
|---|---|---|
| S-02 | 1 띠 공지 `body[data-notice]` · 2 지역 `#fl_area` · 3 매물 유형 · 4 거래 유형 · 5 가격 슬라이더 · 6 면적 슬라이더(㎡) · 7 상세조건(주거용 열림) · 8 거래가능만 · 9 카드 `UI.reCard` · 10 지도(묶음 · 확대 100~300% · 지도 전체 보기 · 모바일 목록 보기) · 11 핀 → 상세 · 12 층수 · 13 사용승인일 · 14 지도로 찾기 줄 | 0 (지도 이동 시 목록 갱신은 시연에서 생략) |
| S-03 | 1 띠 공지 · 2 탭(업종 · 브랜드) · 3 순위 한 줄 · 4 업종 아이콘(같은 화면) · 5 창업예산 · 6 월수익 · 7 권리금 · 8 목록(추천 우선) · 10 상가모아형 카드 · 검색(1~30자) | 9 아래 영역(협의) 넣지 않음 |
| S-04 | 1 탭 · 2 순위 · 3 브랜드 원형 ‹ › + 요약 카드 · 4 창업예산 · 5 월수익 · 6 권리금 · 7 브랜드 검색 · 8 브랜드 매물 · '양도'만 | 0 |
| S-05 | 1 사진 · 2 매물번호 · 조회수 · 3 상태 · 급매 · 태그 · 분류 · 4 확인일 · 5 찜 · 링크 복사 · 6 핵심 수치 · 7 기준 · 출처 · 8 상권리포트 창 · 9 구성 막대 · 10 인수 정보 · 11 수익 · 경비 / 비용 상세 · 12 매출 구성(도넛 + 표) · 13 매물 · 건물 정보 · 15 핵심 특징 · 16 건물 정보(부동산) · 17 위치(부동산만) · 18 중개사무소(부동산만) · 20 연관 매물 · 21 담당자(PC 따라옴) · 22 진단 신청 · 모바일 아래 바 · 24 부동산 수치 · 25 매물 정보 | 19 완료 내역 · 23 요약 담당자 줄(설계서 삭제) |
| S-07 | 2 안내 · 3 신청자 · 4 매물 종류(프랜차이즈 → 구분 · 업종 · 브랜드) · 5 거래종류 · 가격 · 한글 금액 · 권리금 협의 · 면적 · 층 · 12 추가 정보(유형별) · 7 위치(시까지 / 동까지 · 지도 누르면 자동) · 8 노출 규칙 · 건물 정보(유형별) · 6 사진 · 동의 · 11 접수번호 | 10 담당자 카드(설계서 삭제) |
| S-08 | 1 진행 단계 · 2 상담 구분(?type) · 3 진단 내용 · 4 양수 희망 · 5 양도 희망(주소 · 지도 · 금액 · 층 · 면적 · 권리금 협의) · 6 연락 정보 · 7 정식 등록 안내 · 8 접수 후 화면 · 바로 연결 | 0 |
| S-09 | 1 분류 탭 · 2 후기 카드 · 3 리포트 카드 · 4 고민 · 진단 · 결과 · 5 비슷한 매물 · 상담 신청 · 6 리포트 상세 | 0 |
| S-12 | 1 회사 개요 · 2 일하는 방식(회신 대기) · 3 전문가 · 4 오시는 길 · 5 상권분석(협의) · 6 · 7 FAQ 분야 · 주제 · 8 아코디언 · 9~11 제휴 문의 · 12 · 13 약관 · 시행일 | 0 |
| S-13 | 1 대상 탭(걸러 보기) · 2 다시 검색(매물번호 → 상세) · 3 요약 + 지도로 보기 · 4 프랜차이즈 묶음 · 5 더보기 · 6 부동산 묶음(0건 안내 + 세 길) | 0 |
| S-14 | 15 상단 바 · 16 닫기 · 1 종류 탭 · 2 매물 유형 · 3 거래 유형 · 4 지역 · 5 가격 · 6 면적 · 7 검색(역 · 동 · 브랜드) · 8 축척(160% 이상 동 단위) · 9 범례 · 10 원 누르기 → 목록 거르기 / 핀 → 상세 · 11 섞인 목록 · 정렬 · 20건씩 · 12 · 13 카드 · 14 모바일 | 0 |

## 시안 19 — 가온대학교 산학협력단 (가상)

| 메뉴 | 하위메뉴 | 파일 | 내용 | 이동 |
|---|---|---|---|---|
| 메인 | - | `jsp/sian_19/index.jsp` | 다양성 확인용 메인 (SIAN.md 시안 지도) | 하위 메뉴 · 더보기는 `data-soon` |
| 컴포넌트 모음 | - | `jsp/sian_19/ui.jsp` | 버튼 · 상태 · 탭 · 폼 칸 · 체크 · 토스트 | - |

- 메뉴와 하위 메뉴는 `tools/build_sian_19.py`의 MENU

## 시안 20 — 해솔시 관광재단 (가상)

| 메뉴 | 하위메뉴 | 파일 | 내용 | 이동 |
|---|---|---|---|---|
| 메인 | - | `jsp/sian_20/index.jsp` | 다양성 확인용 메인 (SIAN.md 시안 지도) | 하위 메뉴 · 더보기는 `data-soon` |
| 컴포넌트 모음 | - | `jsp/sian_20/ui.jsp` | 버튼 · 상태 · 탭 · 폼 칸 · 체크 · 토스트 | - |

- 메뉴와 하위 메뉴는 `tools/build_sian_20.py`의 MENU

## 시안 21 — 든든세이프 (가상)

| 메뉴 | 하위메뉴 | 파일 | 내용 | 이동 |
|---|---|---|---|---|
| 메인 | - | `jsp/sian_21/index.jsp` | 다양성 확인용 메인 (SIAN.md 시안 지도) | 하위 메뉴 · 더보기는 `data-soon` |
| 컴포넌트 모음 | - | `jsp/sian_21/ui.jsp` | 버튼 · 상태 · 탭 · 폼 칸 · 체크 · 토스트 | - |

- 메뉴와 하위 메뉴는 `tools/build_sian_21.py`의 MENU
