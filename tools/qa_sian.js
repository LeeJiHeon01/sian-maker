/* 시안 브라우저 검사 (SKILL 9-2) : 화면 캡쳐 · 모든 화면 상단 메뉴 열기 · 목록 → 상세 화면 전환 중간 장면
 * 사용법: node tools/qa_sian.js <시안번호> [--base http://localhost:8090/sian-maker] [--out 폴더] [--only top,menu,vt,shots] [--page 낱말]
 * Playwright 필요 (전역 설치면 NODE_PATH에 전역 node_modules 경로). 문제가 있으면 종료 코드 2.
 */
'use strict';
const fs = require('fs'), path = require('path'), os = require('os');
const { chromium } = require('playwright');

const argv = process.argv.slice(2);
function opt(name, def) { const i = argv.indexOf('--' + name); return i > -1 ? argv[i + 1] : def; }
const N = argv[0];
if (!/^\d+$/.test(N || '')) { console.error('시안 번호를 주세요: node tools/qa_sian.js 3'); process.exit(1); }
const BASE = opt('base', 'http://localhost:8090/sian-maker').replace(/\/$/, '');
const OUT = opt('out', path.join(os.tmpdir(), 'sian_qa', 'sian_' + N));
const ONLY = opt('only', 'top,menu,vt,shots').split(',');
const PAGE = opt('page', '');
const ROOT = path.join(__dirname, '..', 'jsp');
const MAIN_W = [1920, 1440, 1024, 768, 425, 360], SUB_W = [1440, 360];

function walk(d) {
	return fs.readdirSync(d).flatMap(function (f) {
		const p = path.join(d, f);
		if (fs.statSync(p).isDirectory()) return f === 'include' ? [] : walk(p);
		return p.endsWith('.jsp') ? [p] : [];
	});
}
const pages = walk(path.join(ROOT, 'sian_' + N))
	.map(function (f) { return path.relative(ROOT, f).split(path.sep).join('/'); })
	.filter(function (r) { return !PAGE || r.indexOf(PAGE) > -1; })
	.sort(function (a, b) { return (a.endsWith('/index.jsp') ? -1 : 0) - (b.endsWith('/index.jsp') ? -1 : 0) || a.localeCompare(b); });
const url = function (r) { return BASE + '/jsp/' + r; };
const fails = [];
function fail(kind, page, msg) { fails.push('[' + kind + '] ' + page + ' — ' + msg); }

async function settle(p) {
	await p.evaluate(async function () {
		for (let y = 0; y < document.body.scrollHeight; y += 500) { scrollTo(0, y); await new Promise(function (r) { setTimeout(r, 40); }); }
		scrollTo(0, 0);
	});
	await p.waitForTimeout(500);
}

/* 0. 맨 위로 : 메인과 첫 서브 화면에서 끝까지 내린 뒤 맨 위로 버튼을 누르면 scrollY 0 */
async function top(b) {
	const list = pages.filter(function (r) { return r.endsWith('/index.jsp') && r.split('/').length === 2; }).concat(pages.filter(function (r) { return /List\.jsp$/.test(r); }).slice(0, 1));
	for (const r of list) {
		const p = await b.newPage({ viewport: { width: 1440, height: 900 } });
		await p.goto(url(r), { waitUntil: 'networkidle' });
		await p.evaluate(function () { scrollTo(0, document.body.scrollHeight); });
		await p.waitForTimeout(600);
		const btn = await p.$('.top_btn');
		if (!btn) { fail('맨 위로', r, '.top_btn 없음'); await p.close(); continue; }
		await btn.click();
		await p.waitForTimeout(2500);
		const y = await p.evaluate(function () { return scrollY; });
		if (y > 2) fail('맨 위로', r, '눌러도 맨 위로 가지 않음 (scrollY ' + Math.round(y) + ') → href="#top"');
		await p.close();
	}
	console.log('맨 위로: ' + list.length + '화면 확인');
}

/* 1. 캡쳐 : 메인은 6너비, 서브는 1440 · 360. 세로로 잘라 저장 → 직접 열어 본다 */
async function shots(b) {
	const dir = path.join(OUT, 'shots');
	fs.rmSync(dir, { recursive: true, force: true });
	fs.mkdirSync(dir, { recursive: true });
	let n = 0;
	for (const r of pages) {
		const widths = r.endsWith('/index.jsp') && r.split('/').length === 2 ? MAIN_W : SUB_W;
		for (const w of widths) {
			const p = await b.newPage({ viewport: { width: w, height: 900 } });
			await p.goto(url(r), { waitUntil: 'networkidle' });
			await settle(p);
			const h = await p.evaluate(function () { return document.documentElement.scrollHeight; });
			const step = w < 600 ? 1400 : 1100, name = r.replace(/\.jsp$/, '').replace(/\//g, '_');
			for (let y = 0, i = 0; y < h; y += step, i++) {
				await p.screenshot({ path: path.join(dir, name + '_' + w + '_' + String(i).padStart(2, '0') + '.png'), fullPage: true, clip: { x: 0, y: y, width: w, height: Math.min(step, h - y) } });
				n++;
			}
			await p.close();
		}
	}
	console.log('캡쳐 ' + n + '장 → ' + dir + '  (직접 열어 보기: 배경 경계에 걸친 요소 · 사라진 테두리 · 잘림 · 겹침 · 빈 띠)');
}

/* 2. 상단 메뉴 : 모든 화면에서 주 메뉴 항목마다 마우스를 올려 하위 링크가 새로 보이는지 */
async function menu(b) {
	let checked = 0;
	for (const r of pages) {
		const p = await b.newPage({ viewport: { width: 1440, height: 900 } });
		const errs = [];
		p.on('pageerror', function (e) { errs.push(e.message); });
		await p.goto(url(r), { waitUntil: 'networkidle' });
		const btns = await p.$$('.gnb_nav .gnb_btn');
		if (!btns.length) { await p.close(); continue; }
		checked++;
		const visible = function () {
			return p.evaluate(function () {
				const hd = document.querySelector('.header_wrap') || document.querySelector('header');
				return Array.from(hd.querySelectorAll('a')).filter(function (a) {
					const s = getComputedStyle(a), rc = a.getBoundingClientRect();
					return rc.width > 0 && rc.height > 0 && s.visibility !== 'hidden' && a.closest('[hidden], [inert]') === null && Number(getComputedStyle(a.closest('div, ul, nav')).opacity) > 0.5;
				}).length;
			});
		};
		const before = await visible();
		for (let i = 0; i < btns.length; i++) {
			await p.mouse.move(0, 600);
			await p.waitForTimeout(350);
			await btns[i].hover();
			await p.waitForTimeout(450);
			const after = await visible();
			if (after <= before) fail('메뉴', r, (i + 1) + '번째 주 메뉴에 마우스를 올려도 하위 메뉴가 안 보임');
		}
		if (errs.length) fail('메뉴', r, '스크립트 오류: ' + errs[0]);
		await p.close();
	}
	console.log('상단 메뉴: ' + checked + '화면 확인');
}

/* 3. 화면 전환 : 목록 → 상세로 이어지는 제목 글자가 상자 크기로 늘어나지 않는지 (사진은 늘어나도 된다) */
async function vt(b) {
	let checked = 0;
	for (const r of pages) {
		if (!/List\.jsp$/.test(r)) continue;
		const p = await b.newPage({ viewport: { width: 1440, height: 900 } });
		await p.addInitScript(function () {
			document.addEventListener('click', function (e) {
				const s = e.target.closest && e.target.closest('a') && e.target.closest('a').querySelector('[data-vt]');
				if (s) { const rc = s.getBoundingClientRect(); sessionStorage.setItem('qa_vt_src', JSON.stringify({ name: s.getAttribute('data-vt'), tag: s.tagName, w: rc.width, h: rc.height })); }
			}, true);
			addEventListener('pagereveal', async function (e) {
				const src = JSON.parse(sessionStorage.getItem('qa_vt_src') || 'null');
				if (!src) return;
				sessionStorage.removeItem('qa_vt_src');
				if (!e.viewTransition) { sessionStorage.setItem('qa_vt', JSON.stringify({ src: src, none: true })); return; }
				try { await e.viewTransition.ready; } catch (err) { return; }
				/* 전환 중간에 잰다 : 글자 그림이 상자를 따라 늘어나고 있으면 문제 */
				const de = document.documentElement, nm = src.name;
				const anim = document.getAnimations().filter(function (a) { return a.effect && a.effect.pseudoElement === '::view-transition-group(' + nm + ')'; })[0];
				if (!anim) { sessionStorage.setItem('qa_vt', JSON.stringify({ src: src, none: true })); return; }
				anim.pause();
				anim.currentTime = anim.effect.getComputedTiming().endTime * 0.6;
				const oldW = parseFloat(getComputedStyle(de, '::view-transition-old(' + nm + ')').width), grpW = parseFloat(getComputedStyle(de, '::view-transition-group(' + nm + ')').width);
				anim.play();
				sessionStorage.setItem('qa_vt', JSON.stringify({ src: src, oldW: oldW, grpW: grpW }));
			});
		});
		await p.goto(url(r), { waitUntil: 'networkidle' });
		await p.waitForTimeout(300);
		const a = await p.$('a:has([data-vt])');
		if (!a) { await p.close(); continue; }
		checked++;
		await a.scrollIntoViewIfNeeded();
		await a.hover();
		await a.click();
		await p.waitForLoadState('networkidle');
		await p.waitForTimeout(700);
		const res = JSON.parse(await p.evaluate(function () { return sessionStorage.getItem('qa_vt'); }) || 'null');
		if (!res) fail('전환', r, '상세 화면에서 결과를 받지 못함 (이동 실패?)');
		else if (!res.none && res.src.tag !== 'IMG') {
			const scale = res.oldW / res.src.w;
			if (scale > 1.3) fail('전환', r, '"' + res.src.name + '" 글자가 전환 중 ' + scale.toFixed(1) + '배로 늘어남 → ::view-transition-old/new(' + res.src.name + ') {width: auto; height: auto;}');
		}
		await p.close();
	}
	console.log('화면 전환: 목록 ' + checked + '개 확인');
}

(async function () {
	const b = await chromium.launch();
	console.log('시안 ' + N + ' · 화면 ' + pages.length + '개 · ' + BASE);
	if (ONLY.indexOf('top') > -1) await top(b);
	if (ONLY.indexOf('menu') > -1) await menu(b);
	if (ONLY.indexOf('vt') > -1) await vt(b);
	if (ONLY.indexOf('shots') > -1) await shots(b);
	await b.close();
	if (fails.length) { console.error('문제 ' + fails.length + '건'); fails.forEach(function (f) { console.error(' ' + f); }); process.exit(2); }
	console.log('맨 위로 · 메뉴 · 전환 문제 0건 (캡쳐는 직접 보고 판단)');
})();
