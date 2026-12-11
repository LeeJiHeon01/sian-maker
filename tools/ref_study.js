/* 레퍼런스 디자인 분석 도구 (SKILL 5-1 · references/inspiration.md)
 * 원칙: 허용된 사이트만 · 화면 캡쳐만(HTML · CSS · JS · 이미지 원본 저장 안 함) · 캡쳐는 임시 폴더에 두고 분석 뒤 삭제 · 출처와 날짜는 기록
 *
 * 1) 확인:  node tools/ref_study.js check <url...>
 *           robots.txt(User-agent * 와 이 도구 이름) 판정 + 이용약관 링크를 찾아 자동 수집 · 복제 관련 문장을 보여 준다. 아무것도 저장하지 않는다.
 * 2) 캡쳐:  node tools/ref_study.js shot <url> --ok "약관 확인 결과 한 줄"
 *           robots 가 막으면 거부한다. --ok 없이는 캡쳐하지 않는다(약관을 사람이 · 에이전트가 읽고 확인했다는 표시).
 *           1440 · 375 너비 화면만 임시 폴더(sian_ref/<호스트>)에 저장한다.
 * 3) 삭제:  node tools/ref_study.js clean [호스트]   분석이 끝난 캡쳐를 지운다 (호스트를 빼면 전부)
 * 기록(출처 URL · 날짜 · 판정 · 뽑은 패턴)은 .claude/skills/sian-maker/references/inspiration_log.md 에 에이전트가 적는다.
 */
'use strict';
const fs = require('fs'), path = require('path'), os = require('os');
const UA = 'sian-maker-ref-study/1.0 (design-reference; single visit)';
const TMP = path.join(os.tmpdir(), 'sian_ref');
const [cmd, ...rest] = process.argv.slice(2);

async function get(url, ms) {
	const ctl = new AbortController(), t = setTimeout(function () { ctl.abort(); }, ms || 15000);
	try {
		const r = await fetch(url, { headers: { 'User-Agent': UA }, redirect: 'follow', signal: ctl.signal });
		return { status: r.status, text: r.ok ? await r.text() : '', url: r.url };
	} catch (e) { return { status: 0, text: '', err: String(e.message || e) }; } finally { clearTimeout(t); }
}

/* robots.txt : 이 도구 이름 그룹이 있으면 그것을, 없으면 * 그룹을 따른다. 가장 긴 규칙이 이긴다 */
function robotsAllows(txt, pathname) {
	const groups = [];
	let cur = null, lastWasAgent = false;
	txt.replace(/\r/g, '').split('\n').forEach(function (raw) {
		const line = raw.replace(/#.*/, '').replace(/^﻿|​/g, '').trim();
		const m = /^([A-Za-z-]+)\s*:\s*(.*)$/.exec(line);
		if (!m) return;
		const k = m[1].toLowerCase(), v = m[2].trim();
		if (k === 'user-agent') {
			if (!lastWasAgent) { cur = { agents: [], rules: [] }; groups.push(cur); }
			cur.agents.push(v.toLowerCase());
			lastWasAgent = true;
		} else if (cur && (k === 'allow' || k === 'disallow')) {
			cur.rules.push({ allow: k === 'allow', p: v });
			lastWasAgent = false;
		} else lastWasAgent = false;
	});
	const mine = groups.filter(function (g) { return g.agents.some(function (a) { return a !== '*' && UA.toLowerCase().indexOf(a) === 0; }); });
	const use = mine.length ? mine : groups.filter(function (g) { return g.agents.indexOf('*') > -1; });
	let best = null;
	use.forEach(function (g) {
		g.rules.forEach(function (r) {
			if (r.p === '') return;
			const re = new RegExp('^' + r.p.replace(/[.+?^${}()|[\]\\]/g, '\\$&').replace(/\*/g, '.*').replace(/\\\$$/, '$'));
			if (re.test(pathname) && (!best || r.p.length > best.p.length || (r.p.length === best.p.length && r.allow))) best = r;
		});
	});
	return { allowed: !best || best.allow, rule: best ? (best.allow ? 'Allow: ' : 'Disallow: ') + best.p : '(해당 규칙 없음)', group: mine.length ? '이 도구' : '*' };
}

const TERM_WORDS = /(자동|크롤|스크랩|스크래|로봇|봇|수집|복제|무단|전재|캡처|캡쳐|robot|crawl|scrap|automat|harvest|reproduc)/i;
async function terms(home) {
	const links = [];
	(home.text.match(/<a\b[^>]*href="[^"]+"[^>]*>[\s\S]*?<\/a>/gi) || []).forEach(function (a) {
		const label = a.replace(/<[^>]+>/g, '').replace(/\s+/g, ' ').trim();
		if (/(이용약관|이용 약관|저작권|terms|copyright|legal)/i.test(label)) {
			const href = /href="([^"]+)"/i.exec(a)[1];
			try { links.push({ label: label, url: new URL(href, home.url).href }); } catch (e) { /* 건너뜀 */ }
		}
	});
	const out = [];
	for (const l of links.slice(0, 3)) {
		const r = await get(l.url);
		const sentences = r.text.replace(/<script[\s\S]*?<\/script>|<style[\s\S]*?<\/style>/gi, ' ').replace(/<[^>]+>/g, ' ').replace(/&nbsp;/g, ' ').replace(/\s+/g, ' ').split(/(?<=[.。다])\s+/).filter(function (s) { return TERM_WORDS.test(s) && s.length < 300; });
		out.push({ link: l, status: r.status, hits: sentences.slice(0, 8) });
	}
	return out;
}

async function check(urls) {
	for (const u of urls) {
		const url = new URL(u);
		const rb = await get(url.origin + '/robots.txt');
		const verdict = rb.status === 200 ? robotsAllows(rb.text, url.pathname) : { allowed: true, rule: 'robots.txt 없음(' + rb.status + ')', group: '-' };
		console.log('\n## ' + u);
		console.log('- robots.txt: ' + (verdict.allowed ? '허용' : '거부') + ' — ' + verdict.rule + ' (그룹 ' + verdict.group + ')');
		if (!verdict.allowed) { console.log('- 판정: 자동 접근 제한 → 캡쳐하지 않는다'); continue; }
		const home = await get(u);
		const t = await terms(home);
		if (!t.length) console.log('- 이용약관 · 저작권 링크: 첫 화면에서 찾지 못함 → 사이트 하단을 사람이 확인');
		t.forEach(function (x) {
			console.log('- ' + x.link.label + ' (' + x.status + ') ' + x.link.url);
			x.hits.length ? x.hits.forEach(function (h) { console.log('    · ' + h); }) : console.log('    · 자동 수집 · 복제 관련 문장 없음');
		});
		console.log('- 판정: 위 문장을 읽고 자동 접근 금지가 없을 때만 shot --ok "<확인 결과>"');
	}
}

async function shot(u, ok) {
	if (!ok) { console.error('--ok "<약관 확인 결과>" 가 없으면 캡쳐하지 않는다'); process.exit(2); }
	const url = new URL(u);
	const rb = await get(url.origin + '/robots.txt');
	if (rb.status === 200 && !robotsAllows(rb.text, url.pathname).allowed) { console.error('robots.txt 가 막는다 → 캡쳐 거부'); process.exit(2); }
	const { chromium } = require('playwright');
	const dir = path.join(TMP, url.host);
	fs.mkdirSync(dir, { recursive: true });
	const b = await chromium.launch();
	const files = [];
	for (const w of [1440, 375]) {
		const ctx = await b.newContext({ viewport: { width: w, height: 900 }, userAgent: UA + ' Chrome' });
		const p = await ctx.newPage();
		await p.goto(u, { waitUntil: 'networkidle', timeout: 45000 }).catch(function () {});
		await p.evaluate(async function () { for (let y = 0; y < document.body.scrollHeight; y += 600) { scrollTo(0, y); await new Promise(function (r) { setTimeout(r, 120); }); } scrollTo(0, 0); }).catch(function () {});
		await p.waitForTimeout(800);
		const h = Math.min(await p.evaluate(function () { return document.documentElement.scrollHeight; }), 16000);
		const step = w < 600 ? 1600 : 1100;
		for (let y = 0, i = 0; y < h; y += step, i++) {
			const f = path.join(dir, w + '_' + String(i).padStart(2, '0') + '.png');
			await p.screenshot({ path: f, fullPage: true, clip: { x: 0, y: y, width: w, height: Math.min(step, h - y) } });
			files.push(f);
		}
		await ctx.close();
	}
	await b.close();
	console.log('캡쳐 ' + files.length + '장 (임시, 분석 뒤 clean): ' + dir);
	console.log('확인 기록: ' + ok);
}

function clean(host) {
	const target = host ? path.join(TMP, host) : TMP;
	fs.rmSync(target, { recursive: true, force: true });
	console.log('삭제: ' + target);
}

if (require.main !== module) module.exports = { robotsAllows: robotsAllows };
else (async function () {
	if (cmd === 'check') await check(rest);
	else if (cmd === 'shot') { const i = rest.indexOf('--ok'); await shot(rest[0], i > -1 ? rest[i + 1] : ''); }
	else if (cmd === 'clean') clean(rest[0]);
	else { console.log('사용법: check <url...> | shot <url> --ok "<약관 확인>" | clean [호스트]'); process.exit(1); }
})();
