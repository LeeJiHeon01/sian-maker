/* 시안 18 가상 데이터 : 사업공고 · 지원 분야 · 지원 현황 · 교육 · 행사 · 입주기업 · 알림 · 관련기관 (모두 가상, 기준일 2026-12-11) */
window.MOCK = {
	notices: [
		{ id: 1, state: 'ing', field: '기술개발', tit: '2027년 지역 제조기업 공정 자동화 지원사업 참여기업 모집', period: '2026.12.01 ~ 12.14', dday: 3, amount: '기업당 최대 5,000만 원' },
		{ id: 2, state: 'ing', field: '인력 · 교육', tit: '중소기업 재직자 품질관리 실무 과정 위탁 교육기관 모집', period: '2026.12.05 ~ 12.18', dday: 7, amount: '과정당 최대 1,800만 원' },
		{ id: 3, state: 'ing', field: '판로 · 수출', tit: '동해안 수산가공기업 해외 박람회 공동관 참가기업 모집', period: '2026.12.08 ~ 12.24', dday: 13, amount: '부스 · 운송비 70% 지원' },
		{ id: 4, state: 'ing', field: '창업 · 입주', tit: '창업보육센터 2027년 상반기 입주기업 모집', period: '2026.12.10 ~ 2027.01.09', dday: 29, amount: '보육실 12실 · 2년' },
		{ id: 5, state: 'soon', field: '판로 · 수출', tit: '2027년 온라인 판로 지원(상세페이지 · 촬영) 사업 사전 안내', period: '2026.12.15 접수 시작', dday: null, amount: '기업당 최대 600만 원' },
		{ id: 6, state: 'end', field: '기술개발', tit: '2026년 하반기 시제품 제작 지원사업 선정 결과', period: '2026.12.09 발표', dday: null, amount: '선정 18개사' }
	],
	fields: [
		{ key: 'tech', name: '기술개발 지원', photo: 'sian_18/biz-tech-lab.jpg', exp: '공정 자동화 · 시제품 제작 · 시험 인증 비용을 나눠 냅니다.', target: '동해 · 삼척 소재 제조 중소기업', limit: '기업당 최대 5,000만 원', count: 4 },
		{ key: 'export', name: '판로 · 수출 지원', photo: 'sian_18/biz-export-port.jpg', exp: '해외 박람회 공동관 · 바이어 상담 · 온라인 판로를 엽니다.', target: '수출 실적 500만 달러 이하 기업', limit: '부스 · 운송비 최대 70%', count: 3 },
		{ key: 'hr', name: '인력 · 교육 지원', photo: 'sian_18/biz-hr-engineers.jpg', exp: '재직자 직무 교육과 청년 채용 인건비를 지원합니다.', target: '상시 근로자 5인 이상 중소기업', limit: '1인당 월 최대 180만 원', count: 2 },
		{ key: 'startup', name: '창업 · 입주 지원', photo: 'sian_18/biz-startup-office.jpg', exp: '보육실 · 공용 장비 · 투자 연계로 초기 3년을 돕습니다.', target: '창업 7년 이내 기업 · 예비 창업자', limit: '보육실 2년 · 임대료 50%', count: 1 }
	],
	stats: [
		{ label: '지원 기업', unit: '개사', prev: '1,102', now: '1,284', rate: 16.5 },
		{ label: '지원 예산 집행', unit: '억 원', prev: '387', now: '412', rate: 6.5 },
		{ label: '입주기업', unit: '개사', prev: '88', now: '96', rate: 9.1 },
		{ label: '교육 수료', unit: '명', prev: '2,840', now: '3,170', rate: 11.6 }
	],
	edu: [
		{ id: 1, kind: '교육', month: '12', day: '16', week: '화', tit: '스마트공장 MES 기초 실무 (2일 과정)', place: '본원 3층 교육장', seat: '정원 30명 · 잔여 6석', photo: 'sian_18/edu-mes-line.jpg', exp: '생산 실적 입력부터 불량 집계까지 실제 MES 화면으로 실습합니다.' },
		{ id: 2, kind: '행사', month: '12', day: '18', week: '목', tit: '2027년 기업지원사업 통합 설명회', place: '동해 문화예술회관 소공연장', seat: '사전 신청 200명', photo: 'sian_18/edu-briefing.jpg', exp: '내년 지원사업 23개의 일정 · 예산 · 신청 방법을 한 번에 안내합니다.' },
		{ id: 3, kind: '교육', month: '12', day: '22', week: '월', tit: '수출 초보기업 무역서류 작성 실무', place: '온라인 실시간', seat: '정원 50명 · 잔여 21석', photo: 'sian_18/edu-trade-desk.jpg', exp: '인보이스 · 패킹리스트 · 원산지증명서를 직접 써 봅니다.' },
		{ id: 4, kind: '교육', month: '01', day: '08', week: '목', tit: '중대재해 대응 안전관리자 과정', place: '북평 산단 지원센터 2층', seat: '정원 40명 · 잔여 14석', photo: 'sian_18/edu-safety.jpg', exp: '50인 미만 사업장 안전보건관리체계 구축 서류를 함께 만듭니다.' },
		{ id: 5, kind: '행사', month: '01', day: '14', week: '수', tit: '입주기업 투자 IR 데모데이', place: '창업보육센터 1층 라운지', seat: '투자사 9곳 참석', photo: 'sian_18/edu-ir-pitch.jpg', exp: '입주기업 8곳이 투자사 앞에서 사업을 발표하고 1:1 상담을 합니다.' }
	],
	tenants: [
		{ name: '바다온푸드', field: '수산 가공', room: '창업보육동 104호', since: '2024년 입주', exp: '동해산 오징어 · 홍게 간편식을 만들어 편의점 3사에 납품합니다.', photo: 'sian_18/tenant-food.jpg' },
		{ name: '한결정밀', field: '금속 가공', room: '북평 산단 기업지원동 B-07', since: '2023년 입주', exp: '선박 엔진용 정밀 부품을 5축 가공기로 깎습니다.', photo: 'sian_18/tenant-metal.jpg' },
		{ name: '오름센서', field: '산업용 센서', room: '창업보육동 211호', since: '2025년 입주', exp: '시멘트 공장 분진 측정 센서를 만들어 현장 4곳에 설치했습니다.', photo: 'sian_18/tenant-sensor.jpg' },
		{ name: '새솔바이오', field: '해양 바이오 소재', room: '창업보육동 308호', since: '2025년 입주', exp: '해조류에서 뽑은 보습 원료를 화장품 회사에 공급합니다.', photo: 'sian_18/tenant-bio.jpg' }
	],
	board: {
		notice: [
			{ tit: '2027년 기업지원사업 통합 설명회 사전 신청 안내', date: '2026.12.10', pin: true },
			{ tit: '연말 시스템 점검으로 12월 27일(일) 온라인 신청이 멈춥니다', date: '2026.12.08' },
			{ tit: '2026년 하반기 시제품 제작 지원사업 협약 서류 제출 안내', date: '2026.12.05' },
			{ tit: '북평 산단 지원센터 공용 장비 사용료 조정 안내', date: '2026.12.01' }
		],
		press: [
			{ tit: '동해산업진흥원, 수산가공기업 수출 상담 1,200만 달러 성과', date: '2026.12.09' },
			{ tit: '입주기업 오름센서, 산업 안전 기술 공모전 최우수상', date: '2026.12.03' },
			{ tit: '지역 제조기업 공정 자동화 지원 3년 성과 보고회 열려', date: '2026.11.27' },
			{ tit: '창업보육센터 입주율 94%… 개소 뒤 가장 높아', date: '2026.11.20' }
		],
		file: [
			{ tit: '2027년 기업지원사업 시행 계획서 (PDF, 4.2MB)', date: '2026.12.10' },
			{ tit: '지원사업 신청서 · 사업계획서 서식 모음 (HWP, 1.1MB)', date: '2026.12.01' },
			{ tit: '입주기업 공용 장비 목록 · 사용료표 (XLSX, 86KB)', date: '2026.11.28' },
			{ tit: '2026년 기업 지원 성과 자료집 (PDF, 12.8MB)', date: '2026.11.15' }
		]
	},
	orgs: [
		['hanul_tp', '한울테크노파크'], ['dongnyeok', '동녘중소기업지원센터'], ['badasol', '바다솔산업단지공단'], ['saebyeok', '새벽창업보육협회'],
		['mulgyeol', '물결수출지원센터'], ['danbi', '단비기술평가원'], ['solbit', '솔빛고용센터'], ['ieum', '이음디자인진흥센터']
	]
};
