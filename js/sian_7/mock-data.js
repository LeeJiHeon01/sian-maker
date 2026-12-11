/* ==========================================================
   mock-data.js — 시안 7 (한빛AX혁신센터) 가짜 데이터
   기관 · 기업 · 사업은 모두 가상이다.
   ========================================================== */
window.MOCK = {
  metrics: { companies: 312, datasets: 1248, accuracy: 97, trend: [12, 18, 15, 24, 28, 26, 35, 41, 39, 48, 55, 62] },

  // stage: none(데이터 없음) | raw(데이터는 있음) | model(모델 도입) | field(현장 실증)
  programs: [
    { id: 1, stage: ['none'], name: '제조 데이터 수집 · 구축 지원', support: '센서 · 수집 장비 구축비', limit: '최대 5,000만 원', period: '6개월', tag: '데이터 구축' },
    { id: 2, stage: ['none', 'raw'], name: '산업 데이터 라벨링 바우처', support: '라벨링 전문기업 매칭 · 비용 지원', limit: '최대 3,000만 원', period: '4개월', tag: '바우처' },
    { id: 3, stage: ['raw'], name: '데이터 분석 컨설팅', support: '전문가 4주 진단 · 활용 과제 도출', limit: '무상 (자부담 없음)', period: '1개월', tag: '컨설팅' },
    { id: 4, stage: ['raw', 'model'], name: 'AI 모델 개발 공동과제', support: '공급기업 매칭 · 모델 개발비', limit: '최대 1억 원', period: '8개월', tag: '공동개발' },
    { id: 5, stage: ['model'], name: '검증 모델 도입 패키지', support: '센터 실증 모델 이전 · 커스터마이징', limit: '최대 4,000만 원', period: '3개월', tag: '도입' },
    { id: 6, stage: ['model', 'field'], name: '현장 실증 테스트베드', support: '센터 장비 · 라인 무상 사용', limit: '최대 6개월 사용', period: '상시', tag: '실증' },
    { id: 7, stage: ['field'], name: 'AX 성과 확산 지원', support: '도입 성과 인증 · 판로 연계', limit: '최대 2,000만 원', period: '5개월', tag: '확산' }
  ],

  // status: open | closing | closed
  notices: [
    { id: 1, title: '2027년 제조 데이터 기업 역량강화 스케일업 지원사업 참여기업 모집', org: '한빛정보산업진흥원', start: '2026-11-10', end: '2026-12-11', status: 'open' },
    { id: 2, title: '절삭공구 · 가공 빅데이터 활용 첨단제조 플랫폼 실증 수요기업 모집', org: '한빛기계부품연구원', start: '2026-11-03', end: '2026-11-26', status: 'closing' },
    { id: 3, title: 'AI 도입 컨설팅 지원사업 수요기업 모집 (제조업 AI 융합형)', org: '한빛AX혁신센터', start: '2026-11-17', end: '2026-12-19', status: 'open' },
    { id: 4, title: '비전 검사 AI 모델 현장 적용 실증 과제 공모', org: '한빛디지털혁신본부', start: '2026-11-12', end: '2026-11-28', status: 'closing' },
    { id: 5, title: '산업 데이터 라벨링 전문기업 풀(Pool) 등록 안내', org: '한빛AX혁신센터', start: '2026-10-01', end: '2026-10-31', status: 'closed' },
    { id: 6, title: '탄소배출 예측 모델 도입 지원 시범사업 참여기업 모집', org: '한빛테크노파크', start: '2026-09-15', end: '2026-10-15', status: 'closed' }
  ],

  // format: 이미지 | 시계열 | 표 | 영상
  datasets: [
    { id: 1, industry: '자동차 부품', name: '용접 비드 결함 이미지', format: ['이미지'], size: '12만 장', downloads: 1840, trend: [3, 5, 4, 7, 9, 12, 15] },
    { id: 2, industry: '철강 · 금속', name: '압연 공정 센서 시계열', format: ['시계열'], size: '4.2 TB', downloads: 960, trend: [6, 6, 7, 8, 8, 10, 11] },
    { id: 3, industry: '지능형 기계', name: '사출기 고장 이력 · 진동', format: ['시계열', '표'], size: '380 GB', downloads: 1320, trend: [2, 4, 6, 6, 9, 10, 14] },
    { id: 4, industry: '화학 소재', name: '배합 조건별 물성 시험', format: ['표'], size: '8만 건', downloads: 610, trend: [4, 3, 5, 5, 6, 7, 7] },
    { id: 5, industry: '섬유 · 의류', name: '원단 표면 불량 이미지', format: ['이미지'], size: '6만 장', downloads: 540, trend: [1, 2, 2, 4, 5, 6, 8] },
    { id: 6, industry: '에너지 · 설비', name: '공장 전력 사용량 15분 단위', format: ['시계열'], size: '2.1 TB', downloads: 1110, trend: [5, 7, 6, 8, 11, 12, 13] },
    { id: 7, industry: '조선 · 해양', name: '도장 공정 작업 영상', format: ['영상'], size: '920 시간', downloads: 280, trend: [1, 1, 2, 2, 3, 3, 4] },
    { id: 8, industry: '자동차 부품', name: '프레스 금형 마모 측정', format: ['표', '이미지'], size: '2만 건', downloads: 720, trend: [2, 3, 3, 5, 6, 6, 9] }
  ],

  stories: [
    { id: 1, company: '(주)한빛정밀', who: '생산기술팀 박지훈 팀장', quote: '검사원 3명이 하던 육안 검사를 AI가 대신하고, 사람은 애매한 것만 다시 봅니다.', metric: '재작업률', value: '-38%', img: 'news/meeting.jpg' },
    { id: 2, company: '대명소재(주)', who: '경영지원실 이수연 실장', quote: '원자재를 감으로 사던 시절이 끝났어요. 다음 달 수요가 숫자로 보이니까요.', metric: '재고 비용', value: '연 4억 절감', img: 'news/office.jpg' },
    { id: 3, company: '서진기계', who: '대표 김동현', quote: '설비가 멈추기 3일 전에 알려 줍니다. 야간 비상 출근이 거의 없어졌어요.', metric: '비계획 정지', value: '-61%', img: 'news/workshop.jpg' }
  ]
};
