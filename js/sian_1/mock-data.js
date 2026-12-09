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

/* ==========================================================
   서브 페이지용 데이터 (jsp/sian_1/pages/*)
   ========================================================== */
(function (M) {
  'use strict';

  /* ---------- 시설 상세 (id로 facilities와 연결) + 추가 시설 ---------- */
  M.facilities.push(
    { id: 6, category: '회의실', name: '소회의실 B', img: 'news/meeting.jpg', location: '본관 3층', capacity: 8, fee: '시간당 8,000원', status: 'available', statusText: '오늘 4타임 예약 가능' },
    { id: 7, category: '다목적실', name: '다목적 강의실', img: 'news/workshop.jpg', location: '별관 2층', capacity: 48, fee: '시간당 30,000원', status: 'few', statusText: '이번 주 1일 남음' },
    { id: 8, category: '스튜디오', name: '1인 영상 촬영 부스', img: 'news/making.jpg', location: '별관 지하 1층', capacity: 2, fee: '시간당 10,000원', status: 'available', statusText: '오늘 예약 가능' }
  );
  const FAC_DETAIL = {
    1: { area: '86㎡', hours: '평일 09:00–21:00 · 토 09:00–18:00', unit: 60, price: 20000,
         amenities: ['빔프로젝터 (4K)', '86인치 전자칠판', '화상회의 카메라 · 스피커', '무선 마이크 2대', '정수기'],
         desc: '본관 3층 동쪽 끝에 있는 가장 큰 회의실입니다. ㄷ자 배치로 24명이 앉을 수 있고, 화상회의 장비가 기본으로 설치되어 있어 외부 참석자와 함께하는 회의에 알맞습니다.',
         gallery: ['facility/conference-room.jpg', 'news/meeting.jpg', 'news/office.jpg'] },
    2: { area: '42㎡', hours: '평일 09:00–21:00', unit: 60, price: 12000,
         amenities: ['65인치 TV · HDMI', '화이트보드', '창가 전망 좌석'], desc: '7층 창가에 있어 낮에는 조명 없이도 밝습니다. 소규모 워크숍이나 면접에 많이 씁니다.',
         gallery: ['facility/seminar-room.jpg', 'news/office.jpg'] },
    3: { area: '410㎡', hours: '평일 · 토 09:00–22:00 (4시간 단위)', unit: 240, price: 150000,
         amenities: ['객석 180석 (계단식)', '무대 조명 · 음향 콘솔', '대기실 2실', '휠체어석 6석'], desc: '지역 공연 · 강연 · 시상식을 여는 별관 대강당입니다. 음향 설비 교체 공사로 12월 대관은 일시 중지됩니다.',
         gallery: ['facility/auditorium.jpg', 'news/forum.jpg'] },
    4: { area: '18㎡', hours: '평일 10:00–20:00', unit: 60, price: 15000,
         amenities: ['방음 부스', '마이크 4대 · 오디오 인터페이스', '편집용 PC'], desc: '팟캐스트 · 내레이션 녹음을 위한 방음 스튜디오입니다. 처음 이용하면 20분 장비 안내를 받습니다.',
         gallery: ['facility/sound-studio.jpg', 'equipment/microphone.jpg'] },
    5: { area: '220㎡', hours: '매일 08:00–22:00', unit: 0, price: 0,
         amenities: ['자유석 40석', '개인 사물함', '프린터 · 복사기', '휴게 라운지'], desc: '회원이면 누구나 무료로 쓰는 열린 작업실입니다. 좌석 예약 없이 들어와 빈자리에 앉으면 됩니다.',
         gallery: ['facility/coworking.jpg', 'main/hero-lounge.jpg'] },
    6: { area: '24㎡', hours: '평일 09:00–21:00', unit: 60, price: 8000,
         amenities: ['55인치 TV', '화이트보드'], desc: '8명까지 쓰는 작은 회의실입니다.', gallery: ['news/meeting.jpg'] },
    7: { area: '120㎡', hours: '평일 09:00–21:00 · 토 09:00–18:00', unit: 60, price: 30000,
         amenities: ['이동식 책상 24개', '빔프로젝터', '음향 · 무선 마이크'], desc: '책상을 자유롭게 옮겨 강의 · 실습 · 모임 형태로 바꿀 수 있습니다.', gallery: ['news/workshop.jpg'] },
    8: { area: '9㎡', hours: '평일 10:00–20:00', unit: 60, price: 10000,
         amenities: ['크로마키 배경', '조명 3개', '카메라 거치대'], desc: '혼자서 영상 강의 · 인터뷰를 찍을 수 있는 부스입니다.', gallery: ['news/making.jpg'] }
  };
  M.facilities.forEach(f => Object.assign(f, FAC_DETAIL[f.id] || {}));

  /* ---------- 장비 추가 + 상세 ---------- */
  M.equipment.push(
    { id: 6, category: '조명', name: 'LED 조명 2등 세트', model: 'Godox SL60W II · 소프트박스', img: 'news/making.jpg', unit: '3일 대여', stock: 2, total: 4 },
    { id: 7, category: '촬영', name: '짐벌 스태빌라이저', model: 'DJI RS 3 Mini', img: 'news/workshop.jpg', unit: '1일 대여', stock: 3, total: 3 },
    { id: 8, category: '음향', name: '무선 핀마이크 2채널', model: 'Rode Wireless GO II', img: 'equipment/microphone.jpg', unit: '1일 대여', stock: 0, total: 5 }
  );
  const EQ_DETAIL = {
    1: { deposit: '없음', parts: [['본체', 'Canon EOS 800D', 1], ['렌즈', 'EF-S 18–55mm', 1], ['배터리', 'LP-E17', 2], ['메모리', 'SD 64GB', 1], ['가방', '숄더백', 1]],
         desc: '처음 영상 · 사진을 시작하는 분께 알맞은 기본 세트입니다. 자동 모드로도 충분히 쓸 수 있습니다.' },
    2: { deposit: '없음 (교육 이수자만)', parts: [['본체', 'Sony α7 III', 1], ['렌즈', 'FE 35mm F1.8', 1], ['렌즈', 'FE 85mm F1.8', 1], ['배터리', 'NP-FZ100', 3]],
         desc: '풀프레임 미러리스입니다. 장비 활용 교육을 이수한 회원만 빌릴 수 있습니다.' },
    3: { deposit: '없음', parts: [['마이크', 'Rode NT1 5th', 1], ['붐 암', 'PSA1+', 1], ['팝필터', '-', 1], ['케이블', 'USB-C / XLR', 1]], desc: '집에서 녹음할 때 쓰기 좋은 콘덴서 마이크 세트입니다.' },
    4: { deposit: '없음', parts: [['헤드셋', 'Meta Quest 3', 1], ['컨트롤러', '좌 · 우', 2], ['충전기', 'USB-C 45W', 1]], desc: '체험 · 교육용 VR 헤드셋입니다. 위생 커버를 함께 드립니다.' },
    5: { deposit: '없음', parts: [['노트북', 'MacBook Pro 14 (M3)', 1], ['충전기', '70W', 1], ['외장 SSD', '1TB', 1]], desc: 'Final Cut Pro가 설치된 편집용 노트북입니다. 반납 시 개인 파일은 모두 지워집니다.' },
    6: { deposit: '없음', parts: [['조명', 'SL60W II', 2], ['스탠드', '2.8m', 2], ['소프트박스', '60cm', 2]], desc: '인터뷰 · 제품 촬영용 2등 조명 세트입니다.' },
    7: { deposit: '없음', parts: [['짐벌', 'RS 3 Mini', 1], ['삼각대 그립', '-', 1], ['케이블', '카메라 제어', 1]], desc: '걸으면서 찍어도 흔들림이 적습니다.' },
    8: { deposit: '없음', parts: [['송신기', 'TX', 2], ['수신기', 'RX', 1], ['케이스', '충전 케이스', 1]], desc: '두 사람 대화를 무선으로 녹음합니다.' }
  };
  M.equipment.forEach(e => Object.assign(e, EQ_DETAIL[e.id] || {}));

  /* ---------- 공지사항 (목록 · 상세) ---------- */
  const NTC = [
    ['운영', '12월 시설 예약 접수 일정 안내 (11월 25일 10시 오픈)', '2026-11-19', 1284, 1, true],
    ['점검', '예약 시스템 정기 점검으로 11월 23일(일) 02:00–06:00 이용이 중단됩니다', '2026-11-17', 902, 0, true],
    ['모집', '2027년 상반기 시민 장비 활용 교육 수강생 모집 (선착순 40명)', '2026-11-12', 2210, 2, false],
    ['변경', '별관 한결홀 음향 설비 교체 공사에 따른 대관 일시 중지', '2026-11-05', 768, 1, false],
    ['운영', '동절기(12월–2월) 열린 작업실 운영 시간 변경 안내', '2026-10-30', 1140, 0, false],
    ['모집', '시민 메이커 작품 전시회 참여 작가 모집', '2026-10-24', 655, 2, false],
    ['운영', '장비 대여 반납 시간 변경 (18:00 → 19:00)', '2026-10-18', 1032, 0, false],
    ['안내', '추석 연휴 기간 시설 휴관 안내', '2026-09-26', 1876, 0, false],
    ['결과', '2026년 하반기 공유오피스 입주 단체 선정 결과', '2026-09-19', 943, 1, false],
    ['모집', '2026년 하반기 공유오피스 입주 단체 모집', '2026-08-28', 1520, 3, false],
    ['안내', '본관 주차장 바닥 도색 공사 (9월 2일–4일)', '2026-08-25', 488, 0, false],
    ['운영', '여름철 냉방 운영 시간 안내', '2026-07-01', 602, 0, false],
    ['변경', '스튜디오 예약 단위 변경 (2시간 → 1시간)', '2026-06-20', 711, 0, false],
    ['모집', '청년 창작자 장비 무료 대여 신청 안내', '2026-06-02', 3021, 1, false],
    ['안내', '개인정보처리방침 개정 안내 (6월 1일 시행)', '2026-05-25', 397, 1, false],
    ['결과', '시민 장비 활용 교육 상반기 수료자 발표', '2026-05-15', 820, 1, false],
    ['운영', '5월 가정의 달 가족 체험 프로그램 운영', '2026-04-28', 1194, 0, false],
    ['안내', '한결홀 객석 의자 교체 완료 안내', '2026-04-10', 344, 0, false],
    ['모집', '2026년 상반기 시민 장비 활용 교육 수강생 모집', '2026-03-03', 2688, 2, false],
    ['운영', '온라인 예약 시스템 개편 안내', '2026-02-16', 4120, 1, false],
    ['안내', '설 연휴 기간 시설 휴관 안내', '2026-02-09', 1560, 0, false],
    ['결과', '2025년 시설 · 장비 이용 만족도 조사 결과', '2026-01-20', 905, 1, false],
    ['운영', '2026년 시설 이용 요금 안내', '2026-01-02', 2833, 1, false]
  ];
  const FILES = [['대관신청서_2027.hwp', '48KB'], ['사용계획서_서식.pdf', '212KB'], ['안내문.pdf', '1.2MB']];
  M.notices = NTC.map((n, i) => ({
    id: i + 1, tag: n[0], title: n[1], date: n[2], views: n[3], isNew: i < 2, pin: n[5],
    files: FILES.slice(0, n[4]), author: '시설운영팀'
  }));
  M.noticeBody = [
    '2026년 12월 이용분 시설 예약을 아래와 같이 받습니다. 접수는 선착순이며, 한 단체가 한 달에 예약할 수 있는 시간은 최대 12시간입니다.',
    '접수가 시작되면 접속자가 많아 화면이 늦게 열릴 수 있습니다. 새로고침을 반복하지 말고 잠시 기다려 주세요.',
    '예약 승인 결과는 신청 후 2일 안에 문자로 알려 드리며, 마이페이지 > 시설 예약 내역에서도 확인할 수 있습니다.'
  ];
  M.noticeTable = [['접수 시작', '2026. 11. 25.(수) 10:00'], ['이용 기간', '2026. 12. 1.(화) – 12. 31.(목)'], ['대상 시설', '회의실 4실, 다목적 강의실, 스튜디오 2실 (한결홀 제외)'], ['문의', '시설운영팀 031-555-0131']];

  /* ---------- 언론보도 ---------- */
  M.news.push(
    { id: 6, press: '한결일보', img: 'facility/coworking.jpg', title: '공유오피스 하반기 입주 단체 12곳 선정… 사회적 경제 단체 절반', date: '2026-10-02' },
    { id: 7, press: '한결뉴스', img: 'equipment/vr-headset.jpg', title: '어르신 VR 체험 교실 인기, 대기 인원 100명 넘어', date: '2026-09-15' },
    { id: 8, press: '한결시민신문', img: 'facility/auditorium.jpg', title: '한결홀 객석 리모델링 마쳐… 휠체어석 두 배로', date: '2026-08-21' },
    { id: 9, press: '한결방송', img: 'facility/sound-studio.jpg', title: '동네 팟캐스트 30편, 시민지원원 스튜디오에서 태어났다', date: '2026-07-30' },
    { id: 10, press: '한결일보', img: 'main/hero-lounge.jpg', title: '시민지원원 1층 라운지 개방 1년, 하루 평균 300명 찾아', date: '2026-07-04' },
    { id: 11, press: '한결뉴스', img: 'equipment/laptop.jpg', title: '영상 편집 노트북 대여 시작… 7일까지 무료', date: '2026-06-12' },
    { id: 12, press: '한결시민신문', img: 'facility/seminar-room.jpg', title: '전망 세미나실, 지역 청년 면접 장소로 무료 개방', date: '2026-05-27' }
  );
  M.news.forEach(n => { n.url = '#'; });

  /* ---------- Q&A ---------- */
  const QNA = [
    ['예약', '단체 예약 시 사업자등록증이 꼭 필요한가요?', '김*연', '2026-11-20', 'wait', false],
    ['장비', 'DSLR 대여 기간을 하루 연장할 수 있나요?', '박*호', '2026-11-19', 'done', false],
    ['예약', '한결홀 12월 대관이 정말 안 되나요?', '이*진', '2026-11-18', 'done', false],
    ['기타', '주차 할인은 몇 시간까지 되나요?', '최*아', '2026-11-16', 'done', true],
    ['회원', '단체 회원으로 바꾸고 싶습니다', '정*우', '2026-11-14', 'done', true],
    ['장비', 'VR 헤드셋 위생 관리는 어떻게 하시나요?', '한*솔', '2026-11-11', 'done', false],
    ['예약', '예약 승인 문자가 오지 않았어요', '오*민', '2026-11-09', 'done', true],
    ['기타', '열린 작업실에서 통화해도 되나요?', '윤*서', '2026-11-05', 'done', false],
    ['장비', '노트북 반납을 다른 사람이 대신 해도 되나요?', '장*훈', '2026-10-31', 'done', false],
    ['예약', '정기 모임으로 매주 같은 시간 예약이 가능한가요?', '임*경', '2026-10-27', 'done', false],
    ['회원', '아이디를 잊어버렸는데 휴대폰 번호가 바뀌었어요', '강*리', '2026-10-22', 'done', true],
    ['기타', '시설 견학 신청은 어디서 하나요?', '조*빈', '2026-10-17', 'done', false],
    ['장비', '장비 파손 시 배상 기준이 궁금합니다', '서*현', '2026-10-12', 'done', false],
    ['예약', '스튜디오 예약 후 인원이 늘면 어떻게 하나요?', '신*영', '2026-10-06', 'done', false]
  ];
  M.qna = QNA.map((q, i) => ({ id: QNA.length - i, cat: q[0], title: q[1], author: q[2], date: q[3], status: q[4], secret: q[5], views: 40 + ((i * 37) % 200) }));
  M.qnaSample = {
    question: '다음 주 화요일 오후에 DSLR 카메라 세트를 빌렸는데, 촬영 일정이 하루 늘어서 수요일 오후까지 쓰고 싶습니다. 온라인에서 연장 신청이 되나요, 아니면 직접 방문해야 하나요?',
    answer: ['안녕하세요, 한결시민지원원 장비대여 창구입니다.', '대여 기간 연장은 반납 예정일 전날 18시까지 마이페이지 > 장비 예약 내역에서 "연장 신청"을 누르면 됩니다. 다음 예약자가 없으면 하루 단위로 최대 2일까지 바로 연장됩니다.', '다음 예약이 이미 있으면 연장이 되지 않으니, 그때는 같은 종류의 다른 장비로 바꿔 드릴 수 있는지 창구(031-555-0142)로 전화 주세요.'],
    answeredBy: '장비대여 창구', answeredAt: '2026-11-19 15:42'
  };

  /* ---------- FAQ ---------- */
  M.faq = [
    { cat: '예약', q: '예약은 언제부터 할 수 있나요?', a: '매달 25일 10시에 다음 달 이용분 예약이 열립니다. 25일이 주말 · 공휴일이면 그 다음 평일에 열립니다.' },
    { cat: '예약', q: '한 번에 몇 시간까지 예약할 수 있나요?', a: '회의실 · 스튜디오는 하루 최대 4시간, 한 달 최대 12시간입니다. 한결홀은 4시간 단위로만 예약합니다.' },
    { cat: '예약', q: '예약 승인은 얼마나 걸리나요?', a: '신청 후 2일(근무일 기준) 안에 문자로 알려 드립니다. 마이페이지에서도 상태를 확인할 수 있습니다.' },
    { cat: '예약', q: '정기 모임도 예약할 수 있나요?', a: '같은 요일 · 시간으로 최대 3개월까지 정기 예약을 신청할 수 있습니다. 신청서에서 "정기 예약"을 고르세요.' },
    { cat: '결제 · 취소', q: '요금은 어떻게 내나요?', a: '승인 문자를 받은 뒤 3일 안에 마이페이지에서 카드 · 계좌이체로 냅니다. 기한이 지나면 예약이 자동 취소됩니다.' },
    { cat: '결제 · 취소', q: '취소하면 환불되나요?', a: '이용 3일 전까지 전액, 2일 전 50%, 전날과 당일은 환불되지 않습니다. 기관 사정으로 취소되면 전액 돌려 드립니다.' },
    { cat: '결제 · 취소', q: '감면 대상은 누구인가요?', a: '한결시 등록 비영리단체 · 장애인 단체 · 청년 단체(19–39세 70% 이상)는 50% 감면됩니다. 증빙 서류를 신청서에 첨부하세요.' },
    { cat: '장비', q: '장비는 누구나 빌릴 수 있나요?', a: '만 19세 이상 회원이면 빌릴 수 있습니다. 미러리스 카메라 등 일부 장비는 장비 활용 교육을 이수해야 합니다.' },
    { cat: '장비', q: '장비를 고장 내면 어떻게 되나요?', a: '사용 중 생긴 고장은 수리비 실비를 배상합니다. 정상적인 사용 중 생긴 노후 고장은 배상하지 않습니다.' },
    { cat: '장비', q: '반납은 어디서 하나요?', a: '별관 지하 1층 장비 대여 창구에 평일 10:00–19:00에 반납합니다. 늦으면 하루마다 다음 대여가 1일씩 제한됩니다.' },
    { cat: '회원', q: '단체 회원은 무엇이 다른가요?', a: '단체 이름으로 예약하고, 여러 담당자가 같은 예약 내역을 볼 수 있습니다. 비영리 증빙이 있으면 감면을 받을 수 있습니다.' },
    { cat: '회원', q: '휴대폰 번호가 바뀌었어요.', a: '로그인 후 마이페이지 > 내 정보 수정에서 본인인증을 다시 하면 번호가 바뀝니다.' },
    { cat: '시설 이용', q: '주차할 수 있나요?', a: '본관 지하 주차장을 씁니다. 시설 이용자는 3시간까지 무료이며, 이후 30분마다 500원입니다.' },
    { cat: '시설 이용', q: '음식물을 가지고 들어가도 되나요?', a: '회의실은 뚜껑 있는 음료만 됩니다. 다과가 필요하면 다목적 강의실을 예약하세요.' }
  ];

  /* ---------- 아카이브 ---------- */
  M.videos = [
    { id: 1, cat: '교육', title: '스마트폰으로 인터뷰 영상 찍기 — 조명 · 소리 기본', time: '18:42', date: '2026-11-10', views: 1820, img: 'news/making.jpg' },
    { id: 2, cat: '행사', title: '2026 시민 메이커 작품 전시회 스케치', time: '04:15', date: '2026-10-30', views: 960, img: 'news/forum.jpg' },
    { id: 3, cat: '시설 안내', title: '처음 오셨나요? 한결시민지원원 3분 둘러보기', time: '03:08', date: '2026-10-12', views: 5410, img: 'main/hero-lounge.jpg' },
    { id: 4, cat: '교육', title: '팟캐스트 녹음 · 편집 실습 1강 — 마이크 거리', time: '22:05', date: '2026-09-25', views: 1240, img: 'facility/sound-studio.jpg' },
    { id: 5, cat: '교육', title: 'VR 헤드셋 처음 써 보기', time: '09:31', date: '2026-09-08', views: 780, img: 'equipment/vr-headset.jpg' },
    { id: 6, cat: '행사', title: '열린 작업실 야간 개방 첫날', time: '02:47', date: '2026-08-20', views: 655, img: 'facility/coworking.jpg' },
    { id: 7, cat: '시설 안내', title: '한결홀 대관 전에 꼭 보세요 — 무대 · 음향 안내', time: '06:12', date: '2026-07-14', views: 1490, img: 'facility/auditorium.jpg' },
    { id: 8, cat: '교육', title: 'DSLR 수동 모드 30분 만에 익히기', time: '31:20', date: '2026-06-30', views: 3302, img: 'equipment/dslr.jpg' },
    { id: 9, cat: '행사', title: '청년 창작자 네트워킹 데이 하이라이트', time: '05:54', date: '2026-06-03', views: 712, img: 'news/meeting.jpg' }
  ];
  M.albums = [
    { id: 1, title: '시민 메이커 작품 전시회', date: '2026-10-30', photos: ['news/forum.jpg', 'news/making.jpg', 'news/workshop.jpg', 'main/hero-lounge.jpg'] },
    { id: 2, title: '영상 촬영 입문 교육 4기', date: '2026-10-21', photos: ['equipment/dslr.jpg', 'news/making.jpg', 'equipment/mirrorless-kit.jpg'] },
    { id: 3, title: '열린 작업실 야간 개방', date: '2026-08-20', photos: ['facility/coworking.jpg', 'main/hero-lounge.jpg', 'news/office.jpg'] },
    { id: 4, title: '한결홀 객석 리모델링 완공', date: '2026-08-12', photos: ['facility/auditorium.jpg', 'news/forum.jpg'] },
    { id: 5, title: '어르신 VR 체험 교실', date: '2026-07-22', photos: ['equipment/vr-headset.jpg', 'news/workshop.jpg'] },
    { id: 6, title: '팟캐스트 녹음 실습', date: '2026-06-17', photos: ['facility/sound-studio.jpg', 'equipment/microphone.jpg'] },
    { id: 7, title: '청년 창작자 네트워킹 데이', date: '2026-06-03', photos: ['news/meeting.jpg', 'news/office.jpg', 'facility/seminar-room.jpg'] },
    { id: 8, title: '공유오피스 입주 단체 발표회', date: '2026-04-15', photos: ['facility/conference-room.jpg', 'news/meeting.jpg'] }
  ];
  M.books = [
    { id: 1, cat: '연간 보고서', title: '2025 한결시민지원원 연차 보고서', year: 2026, pages: 96, fmt: 'PDF', size: '18.4MB', tone: 1 },
    { id: 2, cat: '안내서', title: '시설 대관 이용 안내서 (2027년판)', year: 2026, pages: 24, fmt: 'PDF', size: '4.2MB', tone: 2 },
    { id: 3, cat: '교육 자료', title: '시민 장비 활용 교육 교재 — 촬영 · 음향 편', year: 2026, pages: 64, fmt: 'PDF', size: '22.1MB', tone: 3 },
    { id: 4, cat: '조사 · 연구', title: '공공 공유공간 이용자 실태 조사', year: 2026, pages: 118, fmt: 'PDF', size: '9.6MB', tone: 4 },
    { id: 5, cat: '연간 보고서', title: '2024 한결시민지원원 연차 보고서', year: 2025, pages: 88, fmt: 'PDF', size: '16.0MB', tone: 1 },
    { id: 6, cat: '교육 자료', title: '팟캐스트 시작하기 워크북', year: 2025, pages: 32, fmt: 'PDF · HWP', size: '3.4MB', tone: 3 },
    { id: 7, cat: '안내서', title: '쉬운 말 이용 안내서 (발달장애인용)', year: 2025, pages: 20, fmt: 'PDF', size: '6.8MB', tone: 2 },
    { id: 8, cat: '조사 · 연구', title: '시민 창작 공간 수요 조사 결과', year: 2024, pages: 74, fmt: 'PDF', size: '7.2MB', tone: 4 }
  ];

  /* ---------- 마이페이지 (로그인한 가상 회원) ---------- */
  M.me = { name: '김한결', id: 'hangyeol_kim', phone: '010-****-5821', email: 'hg.kim@example.com', type: '개인 회원', since: '2025-03-14', org: '' };
  // status: wait 승인 대기 · ok 승인 · pay 결제 대기 · done 이용 완료 · cancel 취소
  M.myFacility = [
    { no: 'F2611-0381', fid: 1, name: '대회의실 A', date: '2026-12-03', time: '14:00–16:00', people: 18, fee: 40000, status: 'pay' },
    { no: 'F2611-0302', fid: 2, name: '전망 세미나실', date: '2026-11-27', time: '10:00–12:00', people: 9, fee: 24000, status: 'ok' },
    { no: 'F2611-0297', fid: 4, name: '녹음 · 팟캐스트 스튜디오', date: '2026-11-26', time: '19:00–20:00', people: 2, fee: 15000, status: 'wait' },
    { no: 'F2610-0144', fid: 7, name: '다목적 강의실', date: '2026-11-08', time: '13:00–17:00', people: 30, fee: 60000, status: 'done', note: '50% 감면' },
    { no: 'F2610-0091', fid: 1, name: '대회의실 A', date: '2026-10-21', time: '09:00–11:00', people: 20, fee: 40000, status: 'done' },
    { no: 'F2609-0233', fid: 6, name: '소회의실 B', date: '2026-10-02', time: '15:00–16:00', people: 5, fee: 8000, status: 'cancel' },
    { no: 'F2609-0120', fid: 2, name: '전망 세미나실', date: '2026-09-17', time: '10:00–12:00', people: 7, fee: 24000, status: 'done' }
  ];
  // status: wait 승인 대기 · ok 수령 대기 · use 대여 중 · done 반납 완료 · cancel 취소
  M.myEquipment = [
    { no: 'E2611-0518', eid: 1, name: 'DSLR 카메라 세트', from: '2026-11-21', to: '2026-11-23', qty: 1, status: 'use' },
    { no: 'E2611-0540', eid: 3, name: '콘덴서 마이크 · 붐 암', from: '2026-11-28', to: '2026-11-30', qty: 1, status: 'ok' },
    { no: 'E2611-0561', eid: 6, name: 'LED 조명 2등 세트', from: '2026-12-02', to: '2026-12-04', qty: 1, status: 'wait' },
    { no: 'E2610-0402', eid: 5, name: '영상편집용 노트북', from: '2026-10-14', to: '2026-10-20', qty: 1, status: 'done' },
    { no: 'E2610-0377', eid: 7, name: '짐벌 스태빌라이저', from: '2026-10-08', to: '2026-10-08', qty: 1, status: 'cancel' }
  ];

  /* ---------- 기관 소개 ---------- */
  M.history = [
    { year: 2026, items: [['11', '온라인 예약 도입 1주년 · 누적 예약 2만 건'], ['08', '한결홀 객석 리모델링 (휠체어석 12석)'], ['03', '청년 창작자 장비 무료 대여 시작']] },
    { year: 2025, items: [['11', '온라인 시설 · 장비 예약 시스템 개통'], ['06', '열린 작업실 야간 개방 시범 운영'], ['02', '별관 스튜디오 2실 신설']] },
    { year: 2023, items: [['09', '공유오피스 입주 단체 모집 시작'], ['04', '시민 장비 활용 교육 1기 운영']] },
    { year: 2021, items: [['05', '한결시민지원원 개원 (본관 · 별관)'], ['01', '한결시 시민지원원 설립 조례 제정']] }
  ];
  M.org = [
    ['원장', '-', '기관 운영 총괄', '031-555-0100'],
    ['기획운영부', '기획예산팀', '사업 계획 · 예산 · 성과 관리', '031-555-0110'],
    ['기획운영부', '시설운영팀', '시설 대관 · 안전 · 주차', '031-555-0131'],
    ['시민지원부', '장비대여팀', '장비 대여 · 수리 · 교육', '031-555-0142'],
    ['시민지원부', '교육협력팀', '시민 교육 · 행사 · 협력 기관', '031-555-0150'],
    ['시민지원부', '공유공간팀', '열린 작업실 · 공유오피스', '031-555-0160']
  ];

  /* ---------- 통합검색 (검색어 → 결과 묶음) ---------- */
  M.searchHot = ['대회의실', '장비 대여', '취소 환불', '주차', '한결홀', '교육 모집'];
})(window.MOCK);

