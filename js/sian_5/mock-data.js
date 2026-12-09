/* ==========================================================
   mock-data.js — 시안 5 (프로토랩) 가짜 데이터 · 견적 단가표
   회사 · 제품 · 모델명은 모두 가상이다.
   ========================================================== */
window.MOCK = {
  // 견적 계산 기준: 기본비 + (가장 긴 변 cm)^2 × 단가 × 소재 배수, 수량 할인, 급행 +30%
  processes: [
    { id: 'fdm', name: 'FDM', full: 'FDM 3D 프린팅', base: 8000, rate: 180, days: 2,
      materials: [{ name: 'PLA', mul: 1 }, { name: 'PETG', mul: 1.2 }, { name: 'ABS', mul: 1.25 }, { name: 'CF 나일론', mul: 2.1 }],
      bars: { 정밀도: 55, 강도: 70, 표면: 45, 속도: 85, 단가: 92 }, uses: ['기능 시제품', '지그 · 치구', '대형 부품'] },
    { id: 'sla', name: 'SLA', full: 'SLA 레진 프린팅', base: 15000, rate: 320, days: 2,
      materials: [{ name: '스탠다드 레진', mul: 1 }, { name: '고인성 레진', mul: 1.4 }, { name: '투명 레진', mul: 1.5 }],
      bars: { 정밀도: 95, 강도: 50, 표면: 95, 속도: 65, 단가: 60 }, uses: ['외관 목업', '피규어', '정밀 부품'] },
    { id: 'laser', name: '레이저', full: '레이저 커팅 · 각인', base: 5000, rate: 60, days: 1,
      materials: [{ name: '아크릴 3T', mul: 1 }, { name: 'MDF 5T', mul: 0.8 }, { name: '원목 합판', mul: 1.1 }],
      bars: { 정밀도: 80, 강도: 60, 표면: 75, 속도: 95, 단가: 95 }, uses: ['판재 가공', '패널 · 간판', '포장 목업'] },
    { id: 'cnc', name: 'CNC', full: 'CNC 절삭 가공', base: 40000, rate: 900, days: 5,
      materials: [{ name: '알루미늄 6061', mul: 1 }, { name: 'POM', mul: 0.8 }, { name: '스테인리스', mul: 1.9 }],
      bars: { 정밀도: 98, 강도: 98, 표면: 85, 속도: 40, 단가: 30 }, uses: ['금속 부품', '양산 전 검증', '고하중 부품'] }
  ],

  // shape: case | gear | figure | building | drone | bottle
  cases: [
    { id: 1, cat: '전자기기', shape: 'case', title: 'IoT 센서 하우징', process: 'SLA', material: '고인성 레진', qty: 40, days: 3, tone: 'blue' },
    { id: 2, cat: '기구 부품', shape: 'gear', title: '컨베이어 감속 기어', process: 'CNC', material: 'POM', qty: 12, days: 5, tone: 'orange' },
    { id: 3, cat: '피규어 · 모형', shape: 'figure', title: '게임 캐릭터 원형', process: 'SLA', material: '스탠다드 레진', qty: 3, days: 2, tone: 'violet' },
    { id: 4, cat: '건축 모형', shape: 'building', title: '주상복합 1:200 모형', process: '레이저', material: '아크릴 3T', qty: 1, days: 4, tone: 'green' },
    { id: 5, cat: '기구 부품', shape: 'drone', title: '드론 프레임 경량화', process: 'FDM', material: 'CF 나일론', qty: 8, days: 2, tone: 'gray' },
    { id: 6, cat: '전자기기', shape: 'bottle', title: '휴대용 공기청정기 목업', process: 'SLA', material: '투명 레진', qty: 5, days: 3, tone: 'sky' }
  ],

  flow: [
    { title: '도면 업로드', desc: 'STL · STEP · OBJ 파일을 올리면 크기와 부피를 자동으로 읽어요.', time: '1분' },
    { title: '즉시 견적', desc: '공정 · 소재 · 수량을 고르면 금액과 출고일이 바로 나와요.', time: '즉시' },
    { title: '엔지니어 검토', desc: '출력 가능 여부와 두께 · 공차를 엔지니어가 한 번 더 확인해요.', time: '2시간 이내' },
    { title: '제작', desc: '24대 장비가 돌아가요. 진행 상황은 문자로 알려 드려요.', time: '1–5일' },
    { title: '검수 · 출고', desc: '치수 검사 후 포장해 택배 또는 방문 수령으로 보내요.', time: '당일 출고' }
  ],

  store: [
    { id: 1, name: 'PL Forge 400', type: 'FDM', size: '400×400×450mm', precision: '±0.1mm', price: 7700000, art: 'printer-dark' },
    { id: 2, name: 'PL Forge 260', type: 'FDM', size: '260×260×260mm', precision: '±0.1mm', price: 2980000, art: 'printer-light' },
    { id: 3, name: 'PL Lumen 8K', type: 'SLA', size: '220×130×250mm', precision: '±0.03mm', price: 1890000, art: 'printer-resin' },
    { id: 4, name: 'PL Mini Edu', type: 'FDM', size: '180×180×180mm', precision: '±0.15mm', price: 690000, art: 'printer-mini' }
  ]
};
