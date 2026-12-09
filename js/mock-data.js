/* ==========================================================
   mock-data.js — 시안용 가짜 데이터
   실제 서비스처럼 구체적인 문구로 채운다. (Lorem ipsum, "사용자1" 금지)
   기관(한결시민지원원)과 관련 정보는 모두 가상이다.
   ========================================================== */
window.MOCK = {
  // 시설: status = available | few | closed
  facilities: [
    {
      id: 1, category: '회의실', name: '대회의실 A', img: 'facility/conference-room.jpg',
      location: '본관 3층', capacity: 24, fee: '시간당 20,000원',
      status: 'available', statusText: '오늘 예약 가능'
    },
    {
      id: 2, category: '회의실', name: '전망 세미나실', img: 'facility/seminar-room.jpg',
      location: '본관 7층', capacity: 12, fee: '시간당 12,000원',
      status: 'few', statusText: '오늘 16:00 이후 1타임 남음'
    },
    {
      id: 3, category: '강당', name: '한결홀', img: 'facility/auditorium.jpg',
      location: '별관 1층', capacity: 180, fee: '4시간 150,000원',
      status: 'available', statusText: '이번 주 3일 예약 가능'
    },
    {
      id: 4, category: '스튜디오', name: '녹음 · 팟캐스트 스튜디오', img: 'facility/sound-studio.jpg',
      location: '별관 지하 1층', capacity: 4, fee: '시간당 15,000원',
      status: 'closed', statusText: '11월 예약 마감'
    },
    {
      id: 5, category: '공유오피스', name: '열린 작업실', img: 'facility/coworking.jpg',
      location: '본관 2층', capacity: 40, fee: '무료 (회원)',
      status: 'available', statusText: '오늘 좌석 17석 남음'
    }
  ],

  // 장비: stock = 남은 수량 / total = 보유 수량
  equipment: [
    {
      id: 1, category: '촬영', name: 'DSLR 카메라 세트', model: 'Canon EOS 800D · 18–55mm',
      img: 'equipment/dslr.jpg', unit: '1일 대여', stock: 3, total: 5
    },
    {
      id: 2, category: '촬영', name: '미러리스 카메라 + 렌즈 2종', model: 'Sony α7 III · 35mm / 85mm',
      img: 'equipment/mirrorless-kit.jpg', unit: '1일 대여', stock: 1, total: 3
    },
    {
      id: 3, category: '음향', name: '콘덴서 마이크 · 붐 암', model: 'Rode NT1 5th · PSA1+',
      img: 'equipment/microphone.jpg', unit: '3일 대여', stock: 4, total: 4
    },
    {
      id: 4, category: 'VR', name: 'VR 헤드셋', model: 'Meta Quest 3 · 컨트롤러 포함',
      img: 'equipment/vr-headset.jpg', unit: '1일 대여', stock: 0, total: 6
    },
    {
      id: 5, category: '컴퓨터', name: '영상편집용 노트북', model: 'MacBook Pro 14 · Final Cut Pro',
      img: 'equipment/laptop.jpg', unit: '7일 대여', stock: 2, total: 8
    }
  ],

  notices: [
    {
      id: 1, tag: '운영', title: '12월 시설 예약 접수 일정 안내 (11월 25일 10시 오픈)',
      date: '2026-11-19', isNew: true
    },
    {
      id: 2, tag: '점검', title: '예약 시스템 정기 점검으로 11월 23일(일) 02:00–06:00 이용이 중단됩니다',
      date: '2026-11-17', isNew: true
    },
    {
      id: 3, tag: '모집', title: '2027년 상반기 시민 장비 활용 교육 수강생 모집 (선착순 40명)',
      date: '2026-11-12', isNew: false
    },
    {
      id: 4, tag: '변경', title: '별관 한결홀 음향 설비 교체 공사에 따른 대관 일시 중지',
      date: '2026-11-05', isNew: false
    },
    {
      id: 5, tag: '운영', title: '동절기(12월–2월) 열린 작업실 운영 시간 변경 안내',
      date: '2026-10-30', isNew: false
    }
  ],

  // 메인 '새소식' = 언론보도 게시판
  news: [
    {
      id: 1, press: '한결일보', img: 'news/forum.jpg',
      title: '시민지원원 한결홀, 올해 대관 1,200건 넘어… 지역 행사 거점으로',
      date: '2026-11-18'
    },
    {
      id: 2, press: '한결뉴스', img: 'news/workshop.jpg',
      title: '청년 창작자 대상 장비 무료 대여, 신청 3주 만에 조기 마감',
      date: '2026-11-11'
    },
    {
      id: 3, press: '한결시민신문', img: 'news/meeting.jpg',
      title: '“회의실 찾느라 헤매지 않아요” 온라인 예약 도입 1년, 이용 방식이 바뀌었다',
      date: '2026-11-03'
    },
    {
      id: 4, press: '한결일보', img: 'news/office.jpg',
      title: '열린 작업실 야간 개방 시범 운영… 직장인 이용 늘어',
      date: '2026-10-27'
    },
    {
      id: 5, press: '한결방송', img: 'news/making.jpg',
      title: '시민 메이커 교육 수료생 작품, 지역 공공디자인 공모전 입상',
      date: '2026-10-20'
    }
  ],

  // 자료실 (공지 탭 옆)
  resources: [
    { id: 1, tag: '서식', title: '2027년 시설 대관 신청서 · 사용 계획서 서식 (한글/PDF)', date: '2026-11-14', isNew: true },
    { id: 2, tag: '안내서', title: '장비 대여 이용 가이드 — 카메라 · 음향 장비 기본 사용법', date: '2026-11-06', isNew: false },
    { id: 3, tag: '보고서', title: '2026년 3분기 시설 · 장비 이용 현황 보고', date: '2026-10-28', isNew: false },
    { id: 4, tag: '서식', title: '단체 이용 시 안전관리 서약서', date: '2026-10-15', isNew: false }
  ],

  // 교육 · 행사 일정 (달력) — type: edu | event | notice
  events: [
    { id: 1, type: 'notice', title: '12월 시설 예약 접수', start: '2026-11-25', end: '2026-11-25' },
    { id: 2, type: 'edu', title: '영상 촬영 입문 (4회차)', start: '2026-11-17', end: '2026-11-20' },
    { id: 3, type: 'edu', title: '팟캐스트 녹음 · 편집 실습', start: '2026-11-24', end: '2026-11-27' },
    { id: 4, type: 'event', title: '시민 메이커 작품 전시회', start: '2026-11-28', end: '2026-11-30' },
    { id: 5, type: 'notice', title: '예약 시스템 정기 점검', start: '2026-11-23', end: '2026-11-23' },
    { id: 6, type: 'event', title: '열린 작업실 야간 개방', start: '2026-11-06', end: '2026-11-07' },
    { id: 7, type: 'edu', title: 'VR 콘텐츠 체험 교실', start: '2026-12-05', end: '2026-12-05' },
    { id: 8, type: 'event', title: '연말 시민 네트워킹 데이', start: '2026-12-12', end: '2026-12-12' }
  ]
};
