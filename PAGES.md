# PAGES.md — 페이지 목록과 이동 흐름

새 페이지를 만들면 반드시 여기에 추가한다.

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/index.jsp | 시안 목록 (테스트 첫 화면) | - | 각 시안 메인 · 컴포넌트 모음으로 이동 |

---

# 시안 1 — 한결시민지원원 (공공기관 톤)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_1/index.jsp | 메인 | home | 헤더 GNB · 바로가기 · 카드 · 더보기 → 모두 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_1/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

## 메인 구성 (위에서부터)

1. 메인 비주얼 — 전체 폭 3장 슬라이드 (페이드, 5.6초 자동 넘김, 이전 · 정지 · 다음)
2. 바로가기 — 시설 예약 · 장비 예약 · 예약 확인 · 이용 안내 · 자주 묻는 질문 · 오시는 길
3. 시설 · 장비 예약 (네이비) — 시설/장비 탭 + 카드 슬라이드
4. 한결 커뮤니티 — 공지사항/자료실 탭 카드 4개 + 교육 · 행사 달력(월 이동, 오늘, 이달 주요 일정)
5. 언론에 비친 한결 — 언론보도 카드 슬라이드

## 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_1/include/header.jsp | 본문 바로가기, 유틸리티 바(관련 사이트 · 로그인 · 회원가입), 로고, GNB 드롭다운(기관소개 · 시설·장비 예약 · 커뮤니티 · 아카이브 · 마이페이지), 통합검색, 전체메뉴(모바일 메뉴) |
| jsp/sian_1/include/footer.jsp | 관련기관 롤링 배너(이전 · 정지 · 다음) + 어두운 푸터(주소 · 대표전화 · 정책 링크) + 맨 위로 버튼 |

## 메인 상태 확인

목록 영역(시설 · 장비 · 공지 · 자료실 · 언론보도)의 상태는 쿼리스트링으로 확인한다.

- `sian_1/index.jsp?state=loading` — 스켈레톤 유지
- `sian_1/index.jsp?state=empty` — 빈 목록 안내
- `sian_1/index.jsp?state=error` — 오류 안내 + 다시 불러오기

## 서브 화면 (jsp/sian_1/<메뉴>/<하위메뉴>/*.jsp · 공통 틀 css/sian_1/sub.css)

모든 서브 화면: 남색 머리(현재 위치 · 제목 · 인쇄 · 주소 복사) → 같은 메뉴 탭(.lnb) → 본문. 상태 확인: 목록 화면에 `?state=loading | empty | error`.
파일 이름: 목록 `…List` · 상세 `…Detail` · 작성/수정/신청 `…Form`. 화면 전용 js는 `js/sian_1/` 아래 같은 경로 · 같은 이름.

| 메뉴 | 하위메뉴 | 파일 (jsp/sian_1/…) | 내용 · 이동 |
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

# 시안 2 — 한결 AI 교육센터 (밝고 친근한 톤 · 그린)

디자인 기준: `DESIGN-sian_2.md` (Hangyeol Sprout) → `css/sian_2/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_2/index.jsp | 메인 | home | GNB의 모집 과정 · 온라인 신청 · 교육 일정 · 수료생 후기 → 같은 페이지 섹션(#courses · #apply · #schedule · #reviews), 나머지 메뉴 · 카드 상세 · 더보기 → "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_2/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

## 메인 구성 (위에서부터)

1. 메인 비주얼 — 민트 바탕 2단(문구 + 둥근 사진 + 노란 개강 칩) 3장 페이드 슬라이드, 6초 자동 넘김, 이전 · 정지 · 다음
2. 바로가기 — 과정 찾기 · 수강 신청 · 내 강의실 · 수료증 발급 · 노트북 대여 · 자주 묻는 질문
3. 지금 모집 중인 과정 — 수준 필터(전체/입문/활용/실무, 개수 표시) + 찜한 과정만 보기 + 과정 카드 슬라이드(D-day, 정원 막대, 찜, 신청하기/대기 신청)
4. 수강 신청 (숲색) — 신청 절차 4단계 + 빠른 신청 폼(과정 · 이름 · 휴대전화 · 거주 구분 · 동의). 검증 오류 표시, 제출하면 접수 완료 화면(접수 번호), 정원 찬 과정은 대기 접수
5. 교육 일정 · 센터 소식 (연한 배경) — 달력(월 이동 · 오늘 · 이달 주요 일정) + 공지 목록 5건 + FAQ 아코디언
6. 수료생 후기 — 왼쪽 제목 · 이전/다음, 오른쪽 후기 카드 슬라이드

## 저장되는 상태 (localStorage)

- `sian2.savedCourses` — 찜한 과정 id 목록 (하트 버튼, "찜한 과정만" 필터)
- `sian2.applications` — 신청 내역. 신청한 과정 카드는 "신청 완료"로 바뀌고, 같은 과정을 다시 신청하면 오류 안내

## 메인 상태 확인

과정 · 공지 · 후기 목록의 상태는 쿼리스트링으로 확인한다.

- `sian_2/index.jsp?state=loading` — 스켈레톤 유지
- `sian_2/index.jsp?state=empty` — 빈 목록 안내
- `sian_2/index.jsp?state=error` — 오류 안내 + 다시 불러오기

## 아직 없는 화면 (만들 순서 제안)

과정 상세 → 전체 과정 목록 → 신청 확인 · 취소 → 내 강의실 · 수료증 발급 → 공지사항 · FAQ · Q&A → 센터 소개 · 오시는 길 → 로그인 · 회원가입 → 이용약관 · 개인정보처리방침

---

## 서브 화면 (jsp/sian_2/<메뉴>/<하위메뉴>/*.jsp · 공통 틀 css/sian_2/sub.css)

모든 서브 화면: 민트 머리(현재 위치 · 제목 · 인쇄 · 주소 복사) → 왼쪽 옆 메뉴(.snb, 1024px 이하는 위쪽 알약 줄) + 본문. 상태 확인: 목록 화면에 `?state=loading | empty | error`.
파일 이름: 목록 `…List` · 상세 `…Detail` · 작성/신청 `…Form`. 화면 전용 js는 `js/sian_2/` 아래 같은 경로 · 같은 이름. 메뉴 순서: 센터소개 맨 앞, 내 강의실 맨 뒤.

| 메뉴 | 하위메뉴 | 파일 (jsp/sian_2/…) | 내용 · 이동 |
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

- 가상 회원: `MOCK.me` (윤서진). 신청 내역은 이 브라우저의 App.store(`sian2.applications`)에 저장.
- 확인 창 `include/confirm.jsp` — 취소 · 탈퇴 화면만 include.

# 시안 3 — 한빛AX혁신센터 (벤토 대시보드 · 제조 AX 지원센터)

디자인 기준: `DESIGN-sian_3.md` (Hanbit Bento) → `css/sian_3/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_3/index.jsp | 메인 | home | GNB → #finder · #notice · #datasets · #stories, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_3/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 벤토 히어로 — 소개 · 검색 / 접수 중 + 실시간 마감 카운트다운 / 데이터 추이 / 정확도 링 / 참여기업 점 / 흐르는 산업 띠(정지)
2. 맞춤 사업 찾기 — 단계 4개(라디오) → 추천 지원사업
3. 사업공고 — 목록형, 마감 임박순/최신순 + 상태 칩
4. 데이터셋 카탈로그 — 산업 필터 + 미니 추이 그래프
5. 도입 기업 이야기 — 한 장씩 슬라이드
6. 상담 띠
- 상태 확인(공고 · 데이터셋 · 이야기): `sian_3/index.jsp?state=loading | empty | error`

---

# 시안 4 — 새봄창업타운 (따뜻한 동네 · 창업 공간)

디자인 기준: `DESIGN-sian_4.md` (Saebom Village) → `css/sian_4/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_4/index.jsp | 메인 | home | GNB → #floors · #plans · #perks · #events · #faq, "입주 상담" → 상담 창, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_4/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 히어로 — 아치형 사진 · 원형 사진 · 회전 배지
2. 층별 안내 — 아이소메트릭 건물(층 클릭) ↔ 층 탭 ↔ 내용
3. 입주 요금 — 월 / 1년 약정 전환 + 요금제별 상담
4. 입주 혜택 · 5. 이번 달 모임(참가 신청 · 남은 좌석) · 6. FAQ
- 상태 확인(모임): `sian_4/index.jsp?state=loading | empty | error`

---

# 시안 5 — 프로토랩 (설계도 · 시제품 제작)

디자인 기준: `DESIGN-sian_5.md` (Protolab Blueprint) → `css/sian_5/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_5/index.jsp | 메인 | home | GNB → #quote · #process · #flow · #cases · #store, 견적함 · 정식 견적 요청 → 견적 창, 도면 업로드 → #upload, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_5/ui.jsp | 컴포넌트 모음 | ui | 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 home.css 없이 불러 본 화면 (새 페이지 만들 때 견본) |

1. 히어로 + 즉시 견적 계산기
2. 공정 비교 (→ 계산기로 이동)
3. 제작 사례 (분류 필터)
4. 진행 방식 (스크롤 진행선)
5. 장비 스토어 (비교 서랍)
6. 도면 끌어다 놓기 → 정식 견적 요청 창
- 상태 확인(제작 사례): `sian_5/index.jsp?state=loading | empty | error`

---

# 시안 6 — 누리골목 (골목 지도 · 지역 상권 · 소상공인)

디자인 기준: `DESIGN-sian_6.md` (Nuri Alley) → `css/sian_6/tokens.css`

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_6/index.jsp | 메인 | home | GNB · 아래 탭 바 → #map · #analysis · #programs · #events · #coupons · #board, 헤더 검색 → 메인 가게 찾기, 지도 요약 "상권 분석" → 같은 골목 탭, 나머지 → "준비 중", 왼쪽 아래 "시안 목록" |
| jsp/sian_6/ui.jsp | 컴포넌트 모음 | ui | 상권 지도 · 상권 분석 · 지원사업 표 · 행사 카드 · 쿠폰 · 게시판을 home.css 없이 불러 본 화면 |

1. 가게 찾기 + 상권 지도 (핀 → 골목 요약, 검색 결과 골목 핀 강조)
2. 골목별 상권 분석 (탭 · 시간대 방문 표 · 업종 구성)
3. 소상공인 지원사업 (구분 칩 · D-day 표)
4. 골목 축제 · 장터 (카드 슬라이드)
5. 동네 쿠폰 (받기 · 취소, 기기에 저장)
6. 공지 · 자료실 탭 + 사장님 상담 창구
- 상태 확인(지원사업 · 행사 · 쿠폰 · 게시판): `sian_6/index.jsp?state=loading | empty | error`

---

# 시안 7 — 온누리청년정책센터 A "청람 길잡이" (청년 정책 플랫폼 · 정보형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_7/index.jsp | 메인 | home | GNB · 바로가기 · 표 · 카드 → 같은 화면 섹션(#finder · #fields · #programs · #spaces · #board) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_7/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 배지 · 정책 표 · 지원사업 카드 · 공간 예약 표 · 마감 목록 · 게시판 · 달력 (home.css 없이) |

## 메인 구성 (위에서부터)
1. 맞춤 정책 찾기(나이 · 사는 곳 · 관심 분야 → 신청 가능 건수) + 이번 주 마감 상자 + 바로가기 6칸
2. 분야별 정책 — 세로 탭 + 표 (맞춤 찾기 "결과 목록 보기"를 누르면 조건이 표에 적용, "조건 지우기")
3. 지원사업 모집 — 카드 슬라이드 (Kit.initSliders, 네모 점)
4. 청년공간 오늘 예약 현황 표 (가능 · 1자리 · 마감)
5. 소통마당(공지 · 행사 · 자료실 탭) + 정책 달력

## 공통 (include)
| 파일 | 내용 |
|---|---|
| jsp/sian_7/include/header.jsp | 본문 바로가기, 로고, GNB(기관소개 · 청년정책 · 지원사업 · 청년공간 · 소통마당 · 자료실 · 마이페이지) 작은 카드 하위 메뉴, 로그인 · 회원가입, 통합검색 창, 전체메뉴(왼쪽 서랍) |
| jsp/sian_7/include/footer.jsp | 협력기관 롤링 띠, 정책 링크 · 관련 사이트 선택, 기관 정보 · SNS, 맨 위로(TOP), 시안 목록 버튼 |

## 메인 상태 확인
- `?state=loading` · `?state=empty` · `?state=error` — 정책 표 · 지원사업 슬라이드 · 공간 예약 표 · 게시판

---

# 시안 8 — 온누리청년정책센터 B "초록 청년살이" (청년 정책 플랫폼 · 생활형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_8/index.jsp | 메인 | home | GNB · 슬라이드 버튼 · 카드 → 같은 화면 섹션(#spaces · #week · #programs · #stories · #notice) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_8/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 사진 슬라이드 · 공간 카드 · 요일 탭 · 지원사업 카드/줄 · 소식 · 공지 · 자주 찾는 서비스 (home.css 없이) |

## 메인 구성 (위에서부터)
1. 사진 슬라이드(페이드 · 6초 자동 · 정지) + 자주 찾는 서비스 6칸
2. 청년공간 — 사진 카드 슬라이드 (Kit.initSliders, 굵은 칸 막대)
3. 이번 주 프로그램 — 요일 탭 7개 → 그날 프로그램 (신청 · 마감 임박 · 마감)
4. 지원사업 — 가장 급한 사업 큰 카드 + 나머지 줄 목록
5. 정책 소식(카드뉴스 3장) + 공지사항

## 공통 (include)
| 파일 | 내용 |
|---|---|
| jsp/sian_8/include/header.jsp | 본문 바로가기, 공지 줄 · 센터 소개 · 로그인 · 회원가입, 로고, 메가 메뉴 GNB, 검색 시트, 전체메뉴(오른쪽 넓은 판) |
| jsp/sian_8/include/footer.jsp | 협력기관 슬라이드, 대표 전화 · SNS · 관련 사이트 펼침, 기관 정보 · 정책 링크, 맨 위로, 시안 목록 버튼 |

## 메인 상태 확인
- `?state=loading` · `?state=empty` · `?state=error` — 공간 · 협력기관 슬라이드 · 지원사업 · 소식 · 공지

---

# 시안 9 — 한빛시 청년창업지원센터 A "남색 공고판" (청년 창업 지원 · 공고 · 일정 중심)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_9/index.jsp | 메인 | home | GNB · 바로가기 · 달력 일정 · 표 → 같은 화면 섹션(#biz · #edu · #rsv · #news) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_9/ui.jsp | 컴포넌트 모음 | ui | 버튼 · 상태 배지 · 칩 · 탭 · 선택 상자 · 마감 달력 · 공고 표 · 교육 카드 · 예약 현황 표 · 소식 · 첨부 · 행사 (home.css 없이) |

## 메인 구성 (위에서부터)

1. 비주얼 — 왼쪽 소개 글 + 가장 빠른 마감 한 줄, 오른쪽 마감 · 행사 달력(달 이동, 날짜 누르면 그날 일정)
2. 바로가기 6칸 — 비주얼 아래에 걸친 흰 판
3. 사업 공고 — 상태 칩(전체 · 접수 중 · 마감 임박 · 접수 예정 · 마감) + 표(좁은 화면은 카드)
4. 교육과정 (남색) — 왼쪽 분야 목록 + 오른쪽 카드 슬라이드(차오르는 막대)
5. 공간 예약 현황 — 날짜 탭(오늘 · 내일 · 모레) + 공간 × 시간 표
6. 센터 소식(공지 │ 자료실 탭, 첨부 버튼) + 12월 행사 일정

## 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_9/include/header.jsp | 본문 바로가기, 로고, 번호 붙은 GNB + 떨어지는 하위 판, 검색 버튼 · 로그인 · 회원가입 · 전체 메뉴(가운데 사이트맵 창), 통합검색 띠 |
| jsp/sian_9/include/footer.jsp | 관련기관 두 줄 흐름 + 정지, 사이트맵 6열 · 상담 창구 · 정책 링크 · 주소, 맨 위로(위로 알약), 시안 목록 버튼 |

---

# 시안 10 — 한빛시 청년창업지원센터 B "청록 창업 계단" (청년 창업 지원 · 단계별 안내 중심)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_10/index.jsp | 메인 | home | GNB · 카드 · 링크 → 같은 화면 섹션(#biz · #edu · #space · #news · #faq) 또는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_10/ui.jsp | 컴포넌트 모음 | ui | 버튼 · D-day · 탭 · 접수 중 카드 · 공고 타임라인 · 계단 탭 · 교육 사진 카드 · 공간 칸 · 소식 카드 · FAQ (home.css 없이) |

## 메인 구성 (위에서부터)

1. 비주얼 — 어두운 사진 전체 폭(투명 헤더가 위에 얹힘) + 큰 글자 + 통합검색 칸, 아래 "지금 접수 중인 공고" 카드 3장
2. 창업 단계별 지원 찾기 — 계단 모양 탭(예비창업자 · 창업 1년 미만 · 창업 1~3년) → 지원사업 · 교육 · 공간 · 상담 추천
3. 사업 공고 — 가로선 위 상태 원 타임라인 4칸 (좁은 화면은 세로)
4. 교육과정 (짙은 청록) — 왼쪽 머리 + 오른쪽 사진 카드 슬라이드(세로 눈금)
5. 회의실 · 스튜디오 예약 — 누르면 펼쳐지는 공간 사진 칸 4개
6. 센터 소식(공지 │ 자료실 카드 2×2, 첫 카드만 청록) + 자주 묻는 질문 아코디언

## 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_10/include/header.jsp | 본문 바로가기, 로고, GNB + 전체 폭 하위 판, 검색 · 로그인 · 전체 메뉴(전체 화면 2단 사이트맵), 가운데 검색 창 |
| jsp/sian_10/include/footer.jsp | 관련기관 슬라이드 + 알약 ‹ ❚❚ ›, 둥근 짙은 청록 판(대표 전화 · 주소 상자 · 정책 링크 · 계단 장식), 맨 위로(세로 알약), 시안 목록 버튼 |

---

# 시안 11 — 한빛시 생활문화재단 A "와인 막 문화 월보" (생활문화 · 매거진형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_11/index.jsp | 메인 | home | 메뉴 · 바로가기 중 메인에 있는 칸은 같은 화면 안 이동(#shows #cal #exhi #course #mag #review #rent #news), 나머지는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_11/ui.jsp | 컴포넌트 모음 | ui | 메인 조각을 home.css 없이 불러 본 화면 |

## 메인 구성 (위에서부터)

1. 표지 — 왼쪽 큰 사진(7) + 오른쪽 명조 제목 · "12월의 무대" 3편 (올리거나 포커스하면 표지 사진 · 날짜가 바뀜)
2. 바로가기 — 번호 붙은 목차 6칸, 표지 아래로 걸침
3. 12월 공연 예매 — 왼쪽 세로 머리(센터 거르기 칩) + 오른쪽 큰 날짜 숫자 줄 (예매 중 · 마감 임박 D-n · 매진)
4. 재단 행사 달력 (짙은 와인) — 월 달력(11월–1월, 화살표 키) + 고른 날 행사 목록, 공연 ■ 전시 ● 강좌 ▲ 행사 ○
5. 전시 안내 — 큰 사진에 글 상자가 겹침 + 오른쪽으로 밀린 작은 전시 2줄
6. 문화강좌 — 분야 칩 + 왼쪽 줄 목록 / 오른쪽 미리보기(강사 · 일정 · 수강료 · 남은 자리)
7. 문화 매거진 — 큰 칸 1 + 사진 칸 2 + 글 칸 1 모자이크
8. 시민 후기 — 좁은 폭 큰 인용 슬라이드 (메인의 유일한 슬라이드)
9. 두 색 나눔 — 왼쪽 짙은 칸 "오늘 대관 가능한 공간"(센터별 빈 공간 수) / 오른쪽 공지사항

## 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_11/include/header.jsp | 본문 바로가기, 날짜 · 계정 줄, 가운데 제호 + 문의 전화 + 검색 · 전체 메뉴, 칸 메가 메뉴(재단소개 → 마이페이지), 오른쪽 서랍, 위에서 내려오는 검색 판 |
| jsp/sian_11/include/footer.jsp | 관련기관 칸 표, 정책 링크 · 재단 정보 · 센터 3곳 연락처 표, 맨 위로, 시안 목록 버튼 |

## 메인 상태 확인

`index.jsp?state=loading` · `?state=empty` · `?state=error` — 공연 · 전시 · 강좌 · 매거진 · 후기 · 대관 · 공지 목록이 스켈레톤 / 빈 목록 / 오류 + 다시 불러오기로 바뀜

---

# 시안 12 — 한빛시 생활문화재단 B "보라 동네 문화지도" (생활문화 · 지도 · 공간형)

| 파일 | 화면 | data-page | 이동 |
|---|---|---|---|
| jsp/sian_12/index.jsp | 메인 | home | 메인에 있는 칸은 같은 화면 안 이동(#map #week #shows #rsv #course #news #review), 나머지는 "준비 중"(data-soon), 왼쪽 아래 "시안 목록" → jsp/index.jsp |
| jsp/sian_12/ui.jsp | 컴포넌트 모음 | ui | 메인 조각을 home.css 없이 불러 본 화면 |

## 메인 구성 (위에서부터)

1. 지도 비주얼 — 왼쪽 제목 + 센터 카드(전체면 3곳 요약, 고르면 운영 · 주소 · 숫자 3칸), 오른쪽 동네 약도 + 센터 핀 3개
2. 바로가기 — 흰 둥근 판 6칸(첫 칸 보라), 지도 아래로 걸침
3. 주간 행사 일정 — 주 고르기 알약 4개 + 요일 7칸 타임라인 (1024 이하 세로)
4. 12월 공연 예매 현황 (짙은 보라) — 표: 공연 · 날짜 · 센터 · 남은 좌석 막대 · 예매 상태 · 예매 버튼
5. 층 도면에서 공간 고르기 — 센터 · 층 고르기 + 도면 위 방 버튼(대관 가능 / 오늘 마감 빗금 / 통로) + 방 정보(넓이 · 정원 · 요금 · 비치 · 오늘 빈 시간 · 신청)
6. 문화강좌 — 분야 탭 + 사진 · 강좌 목록 넓은 판
7. 소식 — 왼쪽 공지 목록 + 오른쪽 매거진 카드 슬라이드 (메인의 유일한 카드 슬라이드)
8. 시민 후기 — 가로로 흐르는 글 띠 + "흐름 멈추기" 버튼

## 센터 거르기 (사이트 전체)

- 헤더 위 줄 "센터 전체 · 한빛 · 은하강 · 솔뫼"와 지도 핀이 같은 값을 쓴다 → `App.store('s12_center')`에 저장, 다른 화면에서도 유지
- 바꾸면 센터 카드 · 주간 일정 · 공연 현황 표 · 층 도면(센터) · 강좌 목록이 그 센터 기준으로 다시 그려짐

## 공통 (include)

| 파일 | 내용 |
|---|---|
| jsp/sian_12/include/header.jsp | 본문 바로가기, 센터 고르기 줄 · 운영 안내 · 로그인, 로고 · 메뉴(재단소개 → 마이페이지) · 아래 가로 띠 하위 메뉴, 검색 · 메뉴 버튼 → 위에서 내려오는 시트(검색 + 사이트맵) |
| jsp/sian_12/include/footer.jsp | 관련기관 알약 롤링 + ‹ ❚❚ ›, 센터 3곳 카드 띠, 짙은 보라 판(재단 정보 · 정책 링크 · 길 장식), 맨 위로, 시안 목록 버튼 |

## 메인 상태 확인

`index.jsp?state=loading|empty|error` — 공연 현황 표 · 공지 · 매거진 목록
