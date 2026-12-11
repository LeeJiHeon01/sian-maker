/* 시안 3 재사용 조각 window.UI : 주소 표 · 목록 + 쪽 번호 · 검색 · 칩 · 폼 검사 · 약관 · 확인 창 · 단계 · 첨부 · 아코디언 · 비밀번호 · 목록 한 줄 그리기 */
(function () {
	'use strict';
	var e = Kit.esc, ic = Kit.icon;

	/* ---------- 주소 표 ---------- */
	var ROUTES = {
		main: '', ui: '',
		greeting: 'about/greeting', work: 'about/work', location: 'about/location',
		bizList: 'support/biz', bizDetail: 'support/biz', bizForm: 'support/biz', fund: 'support/fund', finder: 'support/finder',
		shopMap: 'market/map', analysis: 'market/analysis', alley: 'market/alley',
		eduList: 'edu/edu', eduDetail: 'edu/edu', eduForm: 'edu/edu', consultForm: 'edu/consult', guide: 'edu/guide',
		noticeList: 'community/notice', noticeDetail: 'community/notice',
		archiveList: 'community/archive', archiveDetail: 'community/archive',
		faq: 'community/faq', qnaList: 'community/qna', qnaDetail: 'community/qna', qnaForm: 'community/qna',
		myApply: 'mypage/apply', myConsult: 'mypage/consult', myInfo: 'mypage/info',
		login: 'member/login', join: 'member/join', find: 'member/find',
		search: 'help/search', sitemap: 'help/sitemap', policy: 'help/policy', terms: 'help/terms'
	};
	function url(name, q) {
		var ctx = document.body.getAttribute('data-ctx') || '';
		var dir = ROUTES[name];
		var file = name === 'main' ? 'index' : name;
		var u = ctx + '/jsp/sian_3/' + (dir ? dir + '/' : '') + file + '.jsp';
		if (q) {
			var s = new URLSearchParams();
			Object.keys(q).forEach(function (k) { if (q[k] !== '' && q[k] != null) s.set(k, q[k]); });
			var t = s.toString();
			if (t) u += '?' + t;
		}
		return u;
	}

	/* ---------- 가상 회원 ---------- */
	var USER_KEY = 'sian3_user';
	function user() { return App.store.get(USER_KEY, null); }
	function login(id) { App.store.set(USER_KEY, { id: id || 'learner01', name: MOCK.user.name }); }
	function logout() { App.store.set(USER_KEY, null); }
	function needLogin() {
		if (user()) return true;
		App.store.set('sian3_after_login', location.pathname + location.search);
		location.href = url('login');
		return false;
	}

	/* ---------- 글자 ---------- */
	function hasBatchim(w) {
		var c = String(w).trim().slice(-1).charCodeAt(0);
		if (c >= 0xAC00 && c <= 0xD7A3) return (c - 0xAC00) % 28 !== 0;
		return /[013678lmnr]$/i.test(String(w).trim());
	}
	function josa(w, pair) { var p = pair.split('/'); return w + (hasBatchim(w) ? p[0] : p[1]); }
	function mark(text, q) {
		var t = e(text);
		if (!q) return t;
		var safe = e(q).replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
		return t.replace(new RegExp('(' + safe + ')', 'gi'), '<mark>$1</mark>');
	}
	function won(n) { return Number(n).toLocaleString('ko-KR') + '원'; }

	/* ---------- 서브 틀 : 인쇄 · 주소 복사 ---------- */
	function initSub() {
		document.addEventListener('click', function (ev) {
			if (ev.target.closest('[data-print]')) { window.print(); return; }
			var c = ev.target.closest('[data-copy-url]');
			if (!c) return;
			var text = c.getAttribute('data-copy-url') || location.href;
			var done = function () { App.toast(c.getAttribute('data-copy-msg') || '주소를 복사했습니다.'); };
			if (navigator.clipboard) navigator.clipboard.writeText(text).then(done, done); else done();
		});
		document.addEventListener('click', function (ev) {
			var o = ev.target.closest('[data-logout]');
			if (o) { ev.preventDefault(); logout(); App.toast('로그아웃했습니다.'); setTimeout(function () { location.href = url('main'); }, 600); }
		});
		var u = user();
		App.qa('[data-login-link]').forEach(function (a) {
			if (!u) return;
			a.textContent = '로그아웃';
			a.setAttribute('href', '#');
			a.setAttribute('data-logout', '');
		});
		App.qa('[data-join-link]').forEach(function (a) {
			if (!u) return;
			a.textContent = '마이페이지';
			a.setAttribute('href', url('myApply'));
		});
	}

	/* ---------- 목록 + 쪽 번호 ---------- */
	function pagerHtml(cur, total) {
		if (total <= 1) return '';
		var h = '<button type="button" class="page_control" data-go="' + (cur - 1) + '"' + (cur === 1 ? ' disabled' : '') + ' aria-label="이전 쪽">' + ic('chevron-left') + '</button>';
		var start = Math.max(1, Math.min(cur - 2, total - 4)), end = Math.min(total, start + 4);
		for (var i = start; i <= end; i++) {
			h += '<button type="button" class="num_btn" data-go="' + i + '"' + (i === cur ? ' aria-current="page"' : '') + ' aria-label="' + i + '쪽">' + i + '</button>';
		}
		h += '<button type="button" class="page_control" data-go="' + (cur + 1) + '"' + (cur === total ? ' disabled' : '') + ' aria-label="다음 쪽">' + ic('chevron-right') + '</button>';
		return h;
	}
	function skel(n, rowTag) {
		var row = '<span class="skel_line"></span><span class="skel_line"></span><span class="skel_line"></span>';
		var out = '';
		for (var i = 0; i < n; i++) out += rowTag === 'tr' ? '' : '<li class="skel_row" aria-hidden="true">' + row + '</li>';
		return out;
	}
	function initList(o) {
		var state = { items: o.items || [], page: 1, first: true };
		var per = o.per || 8;
		var isTable = o.list.tagName === 'TBODY';
		var cols = o.cols || 5;
		function wrapMsg(html) {
			return isTable ? '<tr><td colspan="' + cols + '">' + html + '</td></tr>' : '<li>' + html + '</li>';
		}
		function paint() {
			var forced = Kit.forcedState();
			var total = Math.max(1, Math.ceil(state.items.length / per));
			if (state.page > total) state.page = total;
			if (o.count) o.count.textContent = forced === 'empty' || forced === 'error' ? 0 : state.items.length;
			if (forced === 'error') {
				o.list.innerHTML = wrapMsg(Kit.stateMessage(true, '목록을 불러오지 못했습니다. 잠시 뒤 다시 시도해 주세요.'));
				if (o.pager) o.pager.innerHTML = '';
				return;
			}
			if (forced === 'empty' || !state.items.length) {
				o.list.innerHTML = wrapMsg(Kit.stateMessage(false, o.empty || '조건에 맞는 글이 없습니다. 검색어나 분류를 바꿔 보세요.'));
				if (o.pager) o.pager.innerHTML = '';
				return;
			}
			var slice = state.items.slice((state.page - 1) * per, state.page * per);
			o.list.innerHTML = slice.map(o.render).join('');
			Array.prototype.forEach.call(o.list.children, function (li) { li.classList.add('stagger_item'); });
			Kit.stagger(o.list);
			if (o.pager) o.pager.innerHTML = pagerHtml(state.page, total);
		}
		function load(scroll) {
			var forced = Kit.forcedState();
			if (!isTable) o.list.innerHTML = skel(Math.min(per, 4));
			o.list.setAttribute('aria-busy', 'true');
			var wait = forced === 'loading' ? 600000 : (state.first ? 380 : 260);
			App.fakeFetch(null, wait).then(function () {
				o.list.removeAttribute('aria-busy');
				paint();
				if (scroll && o.top) o.top.scrollIntoView({ block: 'start' });
			});
			state.first = false;
		}
		if (o.pager) {
			o.pager.addEventListener('click', function (ev) {
				var b = ev.target.closest('[data-go]');
				if (!b || b.disabled) return;
				state.page = Number(b.getAttribute('data-go'));
				load(true);
			});
		}
		o.list.addEventListener('click', function (ev) { if (ev.target.closest('[data-retry]')) load(); });
		load();
		return {
			set: function (items) { state.items = items; state.page = 1; load(); },
			go: function (p) { state.page = p; load(true); }
		};
	}

	/* ---------- 검색 · 칩 ---------- */
	function bindSearch(form, fn) {
		if (!form) return;
		var input = form.querySelector('input[type="search"], input[name="q"]');
		var q = App.getParam('q');
		if (q && input) input.value = q;
		form.addEventListener('submit', function (ev) { ev.preventDefault(); fn(input ? input.value.trim() : ''); });
	}
	function bindChips(wrap, fn) {
		if (!wrap) return;
		wrap.addEventListener('click', function (ev) {
			var b = ev.target.closest('.cate_chip');
			if (!b) return;
			App.qa('.cate_chip', wrap).forEach(function (c) { c.setAttribute('aria-pressed', c === b ? 'true' : 'false'); });
			fn(b.getAttribute('data-value') || '');
		});
	}
	function chips(list, key, counts) {
		return list.map(function (c, i) {
			var v = c[0], label = c[1];
			return '<button type="button" class="cate_chip" data-value="' + e(v) + '" aria-pressed="' + (i === 0 ? 'true' : 'false') + '">' + e(label) +
				(counts ? '<span>' + (counts[v] || 0) + '</span>' : '') + '</button>';
		}).join('');
	}
	function countBy(items, key) {
		var out = { '': items.length };
		items.forEach(function (it) { out[it[key]] = (out[it[key]] || 0) + 1; });
		return out;
	}

	/* ---------- 폼 검사 ---------- */
	var CHECKS = {
		email: [/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/, '이메일 형식이 맞지 않습니다. 예) name@example.com'],
		phone: [/^01[016789]-?\d{3,4}-?\d{4}$/, '휴대전화 번호 형식이 맞지 않습니다. 예) 010-1234-5678'],
		pw: [/^(?=.*[A-Za-z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,16}$/, '영문 · 숫자 · 특수문자를 섞어 8~16자로 입력해 주세요.'],
		id: [/^[a-z][a-z0-9]{4,11}$/, '영문 소문자로 시작하는 5~12자(영문 소문자 · 숫자)로 입력해 주세요.'],
		birth: [/^(19|20)\d{2}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])$/, '생년월일을 예) 1975-03-08 처럼 입력해 주세요.']
	};
	function labelOf(f) {
		var l = f.id && document.querySelector('label[for="' + f.id + '"]');
		if (f.getAttribute('data-label')) return f.getAttribute('data-label');
		if (l) return l.textContent.replace(/[*\s]+$/, '').replace('필수', '').trim();
		var lg = f.closest('fieldset') && f.closest('fieldset').querySelector('legend');
		return lg ? lg.textContent.trim() : '항목';
	}
	function errBox(f) {
		var id = (f.id || f.name) + '_err';
		var box = document.getElementById(id);
		if (!box) {
			box = document.createElement('p');
			box.className = 'form_err';
			box.id = id;
			var host = f.closest('.designFile, .input_group, .pw_field, .radio_group, .pick_group') || f;
			host.insertAdjacentElement('afterend', box);
		}
		return box;
	}
	function setError(f, msg) {
		var group = f.type === 'radio' || f.type === 'checkbox' ? App.qa('[name="' + f.name + '"]', f.form) : [f];
		if (!msg) {
			group.forEach(function (x) { x.removeAttribute('aria-invalid'); });
			var old = document.getElementById((f.id || f.name) + '_err');
			if (old) old.remove();
			group.forEach(function (x) {
				var d = (x.getAttribute('aria-describedby') || '').split(' ').filter(function (t) { return t && t !== (f.id || f.name) + '_err'; });
				d.length ? x.setAttribute('aria-describedby', d.join(' ')) : x.removeAttribute('aria-describedby');
			});
			return;
		}
		var box = errBox(f);
		box.innerHTML = ic('circle-alert') + e(msg);
		group.forEach(function (x) {
			x.setAttribute('aria-invalid', 'true');
			var d = (x.getAttribute('aria-describedby') || '').split(' ').filter(Boolean);
			if (d.indexOf(box.id) < 0) d.push(box.id);
			x.setAttribute('aria-describedby', d.join(' '));
		});
	}
	function checkField(f) {
		if (f.disabled || f.type === 'hidden' || f.closest('[hidden]')) return '';
		var v = f.type === 'checkbox' || f.type === 'radio' ? null : f.value.trim();
		var name = labelOf(f);
		if (f.required) {
			if (f.type === 'checkbox' && !f.checked) return josa(name, '에/에') + ' 동의해 주세요.';
			if (f.type === 'radio' && !f.form.querySelector('[name="' + f.name + '"]:checked')) return josa(name, '을/를') + ' 골라 주세요.';
			if (f.type === 'file' && !f.files.length) return josa(name, '을/를') + ' 첨부해 주세요.';
			if (v === '') return josa(name, '을/를') + (f.tagName === 'SELECT' ? ' 골라 주세요.' : ' 입력해 주세요.');
		}
		var rule = f.getAttribute('data-check');
		if (v && rule) {
			if (rule.indexOf('same:') === 0) {
				var other = document.querySelector(rule.slice(5));
				if (other && other.value !== f.value) return '비밀번호가 서로 다릅니다.';
			} else if (CHECKS[rule] && !CHECKS[rule][0].test(v)) return CHECKS[rule][1];
		}
		if (v && f.minLength > 0 && v.length < f.minLength) return f.minLength + '자 이상 입력해 주세요. (지금 ' + v.length + '자)';
		if (f.getAttribute('data-need')) {
			var need = document.getElementById(f.getAttribute('data-need'));
			if (need && need.getAttribute('data-ok') !== 'true') return need.getAttribute('data-need-msg') || '확인을 해 주세요.';
		}
		return '';
	}
	function checkForm(form, scope) {
		var first = null, seen = {};
		App.qa('input, select, textarea', scope || form).forEach(function (f) {
			if ((f.type === 'radio') && seen[f.name]) return;
			seen[f.name] = true;
			var m = checkField(f);
			setError(f, m);
			if (m && !first) first = f;
		});
		if (first) {
			first.focus();
			App.toast('입력한 내용을 확인해 주세요.');
			return false;
		}
		return true;
	}
	function liveCheck(form) {
		/* 오류는 칸을 떠날 때 보여 주고, 지우는 것은 입력 중에 한다 (떠날 때 지우면 버튼이 움직여 누른 자리에 없게 된다) */
		form.addEventListener('focusout', function (ev) {
			var f = ev.target;
			if (!f.matches('input, select, textarea') || f.type === 'checkbox' || f.type === 'radio') return;
			if (f.value.trim() === '' && !f.hasAttribute('aria-invalid')) return;
			var m = checkField(f);
			if (m) setError(f, m);
		});
		form.addEventListener('input', function (ev) {
			var f = ev.target;
			if (f.hasAttribute('aria-invalid') && !checkField(f)) setError(f, '');
		});
		form.addEventListener('change', function (ev) {
			var f = ev.target;
			if (f.hasAttribute('aria-invalid')) setError(f, checkField(f));
		});
	}

	/* ---------- 약관 동의 ---------- */
	function initAgree(wrap) {
		if (!wrap) return;
		var all = wrap.querySelector('[data-agree-all]');
		var each = App.qa('[data-agree]', wrap);
		all.addEventListener('change', function () {
			each.forEach(function (c) { c.checked = all.checked; if (c.hasAttribute('aria-invalid')) setError(c, ''); });
		});
		each.forEach(function (c) { c.addEventListener('change', function () { all.checked = each.every(function (x) { return x.checked; }); }); });
		App.qa('.policy_toggle', wrap).forEach(function (b) {
			var p = document.getElementById(b.getAttribute('aria-controls'));
			b.addEventListener('click', function () {
				var open = b.getAttribute('aria-expanded') !== 'true';
				b.setAttribute('aria-expanded', open ? 'true' : 'false');
				b.querySelector('span').textContent = open ? '접기' : '내용 보기';
				Kit.slidePanel(p, open);
			});
		});
	}

	/* ---------- 확인 창 ---------- */
	function confirmBox(msg, okText, danger, title) {
		return new Promise(function (resolve) {
			var dim = document.getElementById('confirm_pop');
			if (!dim) { resolve(false); return; }
			dim.querySelector('.popup_tit').textContent = title || '확인해 주세요';
			dim.querySelector('[data-confirm-msg]').textContent = msg;
			var ok = dim.querySelector('[data-confirm-ok]'), no = dim.querySelector('[data-confirm-no]');
			ok.textContent = okText || '확인';
			ok.className = 'btn ' + (danger ? 'btn-danger' : 'btn-primary');
			App.openModal(dim);
			setTimeout(function () { no.focus(); }, 30);
			function done(v) {
				ok.removeEventListener('click', yes); no.removeEventListener('click', nay);
				dim.removeEventListener('click', out); dim.removeEventListener('keydown', key);
				App.closeModal(dim);
				resolve(v);
			}
			function yes() { done(true); }
			function nay() { done(false); }
			function out(ev) { if (ev.target === dim) done(false); }
			function key(ev) { if (ev.key === 'Escape') done(false); }
			ok.addEventListener('click', yes); no.addEventListener('click', nay);
			dim.addEventListener('click', out); dim.addEventListener('keydown', key);
		});
	}

	/* ---------- 단계 ---------- */
	function goStep(wrap, n) {
		var steps = App.qa('.step_list li', wrap), panels = App.qa('.step_panel', wrap);
		steps.forEach(function (s, i) {
			if (i < n - 1) s.setAttribute('data-done', ''); else s.removeAttribute('data-done');
			if (i === n - 1) s.setAttribute('aria-current', 'step'); else s.removeAttribute('aria-current');
		});
		var next = panels[n - 1];
		var olds = panels.filter(function (p) { return p !== next && !p.hidden; });
		Promise.all(olds.map(App.hide)).then(function () {
			App.show(next);
			var t = next.querySelector('.step_tit, h2');
			if (t) { t.setAttribute('tabindex', '-1'); t.focus({ preventScroll: true }); }
		});
		var top = wrap.querySelector('.step_list') || wrap;
		top.scrollIntoView({ block: 'start' });
	}

	/* ---------- 첨부 · 파일 칸 ---------- */
	function fileBtn(f) {
		return '<li><button type="button" data-soon-file>' + ic('download') + '<span>' + e(f[0]) + '</span><small>' + e(f[1]) + '</small></button></li>';
	}
	function initFiles(scope) {
		App.qa('.designFile input[type="file"]', scope).forEach(function (inp) {
			var box = inp.closest('.designFile'), name = box.querySelector('.file_name');
			var max = Number(inp.getAttribute('data-max-mb') || 10);
			inp.addEventListener('change', function () {
				var f = inp.files[0];
				if (f && f.size > max * 1024 * 1024) {
					inp.value = '';
					setError(inp, max + 'MB 이하 파일만 올릴 수 있습니다.');
					f = null;
				} else setError(inp, '');
				name.textContent = f ? f.name + ' (' + (f.size / 1024 / 1024).toFixed(1) + 'MB)' : '선택한 파일 없음';
				box.classList.toggle('file_on', !!f);
			});
		});
		document.addEventListener('click', function (ev) {
			if (ev.target.closest('[data-soon-file]')) App.toast('시안에서는 파일을 내려받지 않습니다.');
		});
	}

	/* ---------- 아코디언 (FAQ) ---------- */
	function initAcc(list) {
		if (!list) return;
		list.addEventListener('click', function (ev) {
			var b = ev.target.closest('.faq_q');
			if (!b) return;
			var open = b.getAttribute('aria-expanded') !== 'true';
			b.setAttribute('aria-expanded', open ? 'true' : 'false');
			Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
		});
	}

	/* ---------- 비밀번호 칸 ---------- */
	function initPw(scope) {
		App.qa('.pw_field', scope).forEach(function (w) {
			var inp = w.querySelector('input'), t = w.querySelector('.pw_toggle'), caps = w.parentElement.querySelector('.caps_msg');
			if (t) t.addEventListener('click', function () {
				var show = inp.type === 'password';
				inp.type = show ? 'text' : 'password';
				t.setAttribute('aria-pressed', show ? 'true' : 'false');
				t.setAttribute('aria-label', show ? '비밀번호 숨기기' : '비밀번호 보기');
				t.innerHTML = ic(show ? 'eye-off' : 'eye');
			});
			if (caps) ['keydown', 'keyup'].forEach(function (k) {
				inp.addEventListener(k, function (ev) {
					if (!ev.getModifierState) return;
					var on = ev.getModifierState('CapsLock');
					on && caps.hidden ? App.show(caps) : (!on && !caps.hidden ? App.hide(caps) : null);
				});
			});
		});
	}
	function pwLevel(v) {
		var n = 0;
		if (v.length >= 8) n++;
		if (/[A-Za-z]/.test(v) && /\d/.test(v)) n++;
		if (/[^A-Za-z\d]/.test(v)) n++;
		if (v.length >= 12) n++;
		return v ? Math.max(1, n) : 0;
	}

	/* ---------- 목록 한 줄 그리기 ---------- */
	var STATE_TXT = { ing: '접수 중', soon: '마감 임박', wait: '대기 접수', end: '마감' };
	function boardRow(detail, q) {
		return function (n) {
			return '<tr' + (n.pin ? ' class="pin"' : '') + '><td class="m_hide">' + (n.pin ? '<span class="badge bbs_badge">고정</span>' : n.no) + '</td>' +
				'<td class="pc_col">' + e(n.cate) + '</td>' +
				'<td class="tit"><a href="' + url(detail, { id: n.id }) + '"><span data-vt="item_tit">' + mark(n.tit, q) + '</span>' + (n.files && n.files.length ? ic('paperclip') + '<span class="sr_only">첨부 있음</span>' : '') + '</a></td>' +
				'<td class="pc_col">' + e(n.writer) + '</td><td>' + e(n.date) + '</td><td class="m_hide">' + e(n.view) + '</td></tr>';
		};
	}

	/* ---------- 목록 화면 : 칩 · 검색 · 거르기 → initList ---------- */
	function boardPage(o) {
		var g = function (id) { return document.getElementById(id); };
		var st = { cate: App.getParam('cate') || '', q: App.getParam('q') || '' };
		var chipsEl = g('cate_list');
		if (chipsEl && o.chips) {
			chipsEl.innerHTML = chips(o.chips, o.chipKey, countBy(o.items, o.chipKey));
			if (st.cate) App.qa('.cate_chip', chipsEl).forEach(function (c) { c.setAttribute('aria-pressed', c.getAttribute('data-value') === st.cate ? 'true' : 'false'); });
			bindChips(chipsEl, function (v) { st.cate = v; apply(); });
		} else if (chipsEl) chipsEl.remove();
		var L = initList({
			list: g('list'), count: g('list_count'), pager: g('pager'), top: g('list_top') || g('list'),
			per: o.per || 8, cols: 6, empty: o.empty,
			items: filter(), render: function (it) { return o.row(it, st.q); }
		});
		function filter() {
			var q = st.q.toLowerCase();
			var keys = o.keys ? o.keys() : ['tit'];
			return o.items.filter(function (it) {
				if (o.chipKey && st.cate && it[o.chipKey] !== st.cate) return false;
				if (q && !keys.some(function (k) { return String(Array.isArray(it[k]) ? it[k].join(' ') : it[k] || '').toLowerCase().indexOf(q) > -1; })) return false;
				return !o.extra || o.extra(it);
			}).sort(function (a, b) { return (b.pin ? 1 : 0) - (a.pin ? 1 : 0); });
		}
		function apply() {
			var s = new URLSearchParams(location.search);
			['q', 'cate'].forEach(function (k) { st[k] ? s.set(k, st[k]) : s.delete(k); });
			history.replaceState(null, '', location.pathname + (s.toString() ? '?' + s : ''));
			L.set(filter());
		}
		bindSearch(g('search_form'), function (q) { st.q = q; apply(); });
		return { apply: apply, st: st };
	}

	/* ---------- 상세 화면 : ?id= · 제목 · 이전/다음 · 목록 ---------- */
	function detailPage(o) {
		var id = App.getParam('id');
		var list = o.items, i = 0;
		list.forEach(function (it, n) { if (it.id === id) i = n; });
		var it = list[i];
		document.title = (o.tit ? o.tit(it) : it.tit) + ' | 다온시 소상공인 · 상권지원센터';
		document.getElementById('view').innerHTML = o.render(it);
		var pg = document.getElementById('view_paging');
		var prev = list[i - 1], next = list[i + 1];
		function line(lbl, icon, x) {
			return '<div><dt>' + ic(icon) + lbl + '</dt><dd>' + (x ? '<a href="' + url(o.detail, { id: x.id }) + '">' + e(o.tit ? o.tit(x) : x.tit) + '</a>' : '<span>' + lbl + '이 없습니다.</span>') + '</dd></div>';
		}
		if (pg) pg.innerHTML = o.noPaging ? '' : line('이전 글', 'chevron-up', prev) + line('다음 글', 'chevron-down', next);
		var back = document.getElementById('to_list');
		if (back) back.setAttribute('href', url(o.list));
		var btns = document.getElementById('view_btns');
		if (btns && o.buttons) btns.innerHTML = o.buttons(it);
		return it;
	}
	function viewHead(cate, badges, tit, info) {
		return '<header class="bbsView_header"><div class="bbsView_tit"><span class="row_top">' + (cate ? '<span class="cate">' + e(cate) + '</span>' : '') + (badges || '') + '</span>' +
			'<h2 data-vt-target="item_tit">' + e(tit) + '</h2></div><div class="bbsView_info">' +
			info.map(function (x) { return '<dl><dt>' + e(x[0]) + '</dt><dd>' + e(x[1]) + '</dd></dl>'; }).join('') + '</div></header>';
	}
	function viewFiles(files) {
		if (!files || !files.length) return '';
		return '<div class="bbsView_file"><b>첨부 ' + files.length + '</b><ul class="file_list">' + files.map(fileBtn).join('') + '</ul></div>';
	}
	function paras(arr) { return arr.map(function (p) { return '<p>' + e(p) + '</p>'; }).join(''); }


	/* ---------- 시안 3 : 메인 조각 ---------- */
	function img(name) { return Kit.imgPath('sian_3/' + name + '.jpg'); }
	function arw() { return '<span class="btn_arw">' + ic('arrow-right') + '</span>'; }
	function shop(id) { return MOCK.shops.filter(function (s) { return s.id === id; })[0]; }
	var V3 = {
		img: img, arw: arw, shop: shop,
		mapPin: function (s, i) {
			return '<button type="button" class="map_pin" data-shop="' + s.id + '" data-cate="' + s.cate + '" aria-pressed="' + (i === 0) + '" aria-label="' + e(s.name) + ' (' + e(s.cateTxt) + ')">' + ic('map-pin') + '<span>' + e(s.cateTxt) + '</span></button>';
		},
		shopCard: function (s) {
			return '<div class="shop_img"><img src="' + img(s.photo) + '" alt="" width="1200" height="800"></div>' +
				'<div class="shop_body"><span class="cate">' + e(s.cateTxt) + ' · ' + e(s.alley) + '</span><strong>' + e(s.name) + '</strong><p>' + e(s.note) + '</p>' +
				'<a href="' + url('shopMap', { shop: s.id }) + '" class="link_more">가게 정보' + ic('arrow-right') + '</a></div>';
		},
		bizRow: function (b) {
			return '<tr' + (b.state === 'end' ? ' class="closed"' : '') + '><td><span class="badge">' + e(b.field) + '</span></td>' +
				'<th scope="row"><a href="' + url('bizDetail', { id: b.id }) + '">' + e(b.tit) + '</a></th><td>' + e(b.amount) + '</td><td>' + e(b.target) + '</td>' +
				'<td class="biz_dday"><b>' + e(b.dday) + '</b><span>' + e(b.end) + ' 마감</span></td></tr>';
		},
		fundTab: function (f, i) {
			return '<button type="button" role="tab" id="fund_tab_' + i + '" aria-controls="fund_panel_' + i + '" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + '>' +
				'<span class="fund_no">0' + (i + 1) + '</span><span class="fund_name"><strong>' + e(f.name) + '</strong><small>' + e(f.limit) + '</small></span>' + ic('arrow-right') + '</button>';
		},
		fundPanel: function (f, i) {
			return '<div role="tabpanel" class="fund_panel" id="fund_panel_' + i + '" aria-labelledby="fund_tab_' + i + '" tabindex="0"' + (i ? ' hidden' : '') + '>' +
				'<div class="fund_img"><img src="' + img(f.photo) + '" alt="" loading="lazy"></div>' +
				'<div class="fund_info"><h3>' + e(f.name) + '</h3><p>' + e(f.exp) + '</p>' +
				'<dl><div><dt>한도</dt><dd>' + e(f.limit) + '</dd></div><div><dt>금리 · 상환</dt><dd>' + e(f.rate) + '</dd></div><div><dt>대상</dt><dd>' + e(f.target) + '</dd></div></dl>' +
				'<a href="' + url('fund') + '#' + f.id + '" class="btn btn-primary"><span>자금 신청 순서 보기</span>' + arw() + '</a></div></div>';
		},
		alleyRow: function (a, i) {
			return '<li><div class="alley_img"><img src="' + img(a.photo) + '" alt="" loading="lazy"></div>' +
				'<div class="alley_txt"><span class="alley_no">0' + (i + 1) + '</span><h3>' + e(a.name) + '</h3><p>' + e(a.exp) + '</p>' +
				'<dl><div><dt>가게</dt><dd>' + a.shops + '곳</dd></div><div><dt>오가는 사람</dt><dd>' + e(a.people) + '</dd></div><div><dt>빈 점포</dt><dd>' + e(a.empty) + '</dd></div></dl>' +
				'<a href="' + url('analysis', { tab: String(i) }) + '" class="link_more">' + e(a.name) + ' 상권 분석' + ic('arrow-right') + '</a></div></li>';
		},
		eduNode: function (d) {
			return '<li class="stagger_item"><span class="edu_dot" aria-hidden="true"></span><p class="edu_date"><b>' + e(d.date) + '</b><span>' + e(d.dow) + '요일</span></p>' +
				'<span class="badge state ' + e(d.state) + '">' + e(d.seat) + '</span><strong>' + e(d.tit) + '</strong><p class="edu_who">' + e(d.who) + '</p>' +
				'<a href="' + url('eduForm', { id: d.id }) + '" class="btn btn-light sm"><span>신청<span class="sr_only"> — ' + e(d.tit) + '</span></span>' + arw() + '</a></li>';
		},
		storyTile: function (st, big) {
			var s = shop(st.shop);
			return '<figure class="story_tile' + (big ? ' story_big' : '') + '"><img src="' + img(s.photo) + '" alt="" loading="lazy">' +
				'<figcaption><span class="cate">' + e(s.cateTxt) + '</span><blockquote><p>' + e(st.quote) + '</p></blockquote><span class="story_who">' + e(st.who) + '</span></figcaption></figure>';
		},
		slotRow: function (s) {
			function cell(on, part) {
				return on ? '<a href="' + url('consultForm') + '" class="slot_btn">' + part + '<span class="sr_only"> 예약 가능</span></a>' : '<span class="slot_btn off">' + part + '<span class="sr_only"> 마감</span></span>';
			}
			return '<li><span class="slot_day">' + e(s.day) + '</span>' + cell(s.am, '오전') + cell(s.pm, '오후') + '</li>';
		},
		listRow: function (n) {
			return '<li><a href="' + (n.files ? url(n.type ? 'archiveDetail' : 'noticeDetail', { id: n.id }) : url('faq')) + '">' + (n.pin ? '<span class="badge state soon">중요</span>' : (n.type ? '<span class="badge">' + e(n.type) + '</span>' : '')) +
				'<strong>' + e(n.tit || n.q) + '</strong>' + (n.date ? '<span class="date">' + e(n.date.slice(-5)) + '</span>' : '') + '</a></li>';
		}
	};

	/* ---------- 헤더 : 메가 메뉴 · 읽은 만큼 선 (모든 화면) ---------- */
	function initMega() {
		var nav = document.querySelector('[data-mega]'), panel = document.getElementById('mega_menu');
		if (!nav || !panel) return;
		var btns = App.qa('.gnb_btn', nav), timer = null;
		function mark(b) {
			btns.forEach(function (x) { x.setAttribute('aria-expanded', x === b ? 'true' : 'false'); });
			App.qa('.mega_col', panel).forEach(function (c, i) { c.toggleAttribute('data-on', btns[i] === b); });
		}
		function open(b) { clearTimeout(timer); mark(b); App.show(panel); }
		function close() { clearTimeout(timer); btns.forEach(function (x) { x.setAttribute('aria-expanded', 'false'); }); App.hide(panel); }
		btns.forEach(function (b) {
			b.addEventListener('mouseenter', function () { open(b); });
			b.addEventListener('click', function () { b.getAttribute('aria-expanded') === 'true' ? close() : open(b); });
		});
		var wrap = nav.closest('.header_wrap');
		wrap.addEventListener('mouseleave', function () { timer = setTimeout(close, 160); });
		wrap.addEventListener('mouseenter', function () { clearTimeout(timer); });
		wrap.addEventListener('focusout', function (ev) { if (!wrap.contains(ev.relatedTarget)) close(); });
		wrap.addEventListener('keydown', function (ev) {
			if (ev.key !== 'Escape' || panel.hidden) return;
			var cur = btns.filter(function (x) { return x.getAttribute('aria-expanded') === 'true'; })[0];
			close(); if (cur) cur.focus();
		});
	}
	function initRead() {
		var hdr = document.querySelector('.header_wrap'), ticking = false;
		if (!hdr) return;
		function set() {
			var max = document.documentElement.scrollHeight - innerHeight;
			hdr.style.setProperty('--read', max > 0 ? Math.min(1, scrollY / max).toFixed(3) : 0);
			ticking = false;
		}
		addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(set); } }, { passive: true });
		set();
	}

	/* 관련기관 띠 : 기관 수와 상관없이 빈틈없이 흐르도록 목록을 화면 폭만큼 복제 · 멈춤 버튼 */
	function initRoll() {
		var wrap = document.getElementById('link_roll'), track = document.getElementById('roll_track'), stop = document.getElementById('roll_stop');
		if (!track) return;
		var list = track.querySelector('.roll_list'), lastView = 0;
		function build() {
			var view = track.parentNode.clientWidth, w = list.getBoundingClientRect().width;
			if (!w || view === lastView) return;
			lastView = view;
			App.qa('.roll_list[aria-hidden]', track).forEach(function (c) { c.remove(); });
			for (var i = 0, n = Math.max(1, Math.ceil(view / w)); i < n; i++) {
				var c = list.cloneNode(true);
				c.setAttribute('aria-hidden', 'true');
				App.qa('a', c).forEach(function (a) { a.tabIndex = -1; });
				track.appendChild(c);
			}
			track.style.setProperty('--roll_w', w + 'px');
			track.style.setProperty('--roll_time', Math.round(w / 40) + 's');
		}
		build();
		var t = null;
		addEventListener('resize', function () { clearTimeout(t); t = setTimeout(build, 200); });
		if (!stop) return;
		stop.addEventListener('click', function () {
			var on = stop.getAttribute('aria-pressed') !== 'true';
			stop.setAttribute('aria-pressed', on ? 'true' : 'false');
			on ? wrap.setAttribute('data-roll', 'stop') : wrap.removeAttribute('data-roll');
		});
	}

	/* ---------- 묶음 ---------- */
	var UI = {
		boardPage: boardPage, detailPage: detailPage, viewHead: viewHead, viewFiles: viewFiles, paras: paras,
		ROUTES: ROUTES, url: url, user: user, login: login, logout: logout, needLogin: needLogin,
		josa: josa, mark: mark, won: won,
		initSub: initSub, initList: initList, bindSearch: bindSearch, bindChips: bindChips, chips: chips, countBy: countBy,
		checkForm: checkForm, liveCheck: liveCheck, setError: setError, initAgree: initAgree, confirm: confirmBox,
		goStep: goStep, fileBtn: fileBtn, initFiles: initFiles, initAcc: initAcc, initPw: initPw, pwLevel: pwLevel,
		boardRow: boardRow, STATE_TXT: STATE_TXT
	};

	Object.keys(V3).forEach(function (k) { UI[k] = V3[k]; });
	window.UI = UI;
	document.addEventListener('DOMContentLoaded', function () { initMega(); initRead(); initRoll(); initSub(); });
})();
