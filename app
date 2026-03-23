<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<title>Cosmic Empire · Agent</title>
<link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<style>
:root {
  --bg: #060412;
  --surface: #0e0825;
  --card: #130d30;
  --border: #221a48;
  --accent: #b06ef3;
  --cyan: #22d3ee;
  --gold: #fbbf24;
  --text: #ede8f9;
  --dim: #7c6ea8;
  --success: #34d399;
  --danger: #f87171;
  --radius: 16px;
  --safe-bottom: env(safe-area-inset-bottom, 0px);
}

* { box-sizing: border-box; margin: 0; padding: 0; -webkit-tap-highlight-color: transparent; }

html { height: 100%; }

body {
  background: var(--bg);
  color: var(--text);
  font-family: 'DM Sans', sans-serif;
  min-height: 100%;
  overflow-x: hidden;
  -webkit-font-smoothing: antialiased;
}

/* ── Stars ── */
.stars {
  position: fixed; inset: 0; pointer-events: none; z-index: 0;
  background:
    radial-gradient(1px 1px at 8% 15%, rgba(255,255,255,0.7) 0%, transparent 100%),
    radial-gradient(1px 1px at 22% 68%, rgba(255,255,255,0.4) 0%, transparent 100%),
    radial-gradient(1px 1px at 45% 8%,  rgba(255,255,255,0.6) 0%, transparent 100%),
    radial-gradient(1px 1px at 67% 82%, rgba(255,255,255,0.5) 0%, transparent 100%),
    radial-gradient(1px 1px at 88% 32%, rgba(255,255,255,0.6) 0%, transparent 100%),
    radial-gradient(1px 1px at 12% 90%, rgba(255,255,255,0.3) 0%, transparent 100%),
    radial-gradient(1px 1px at 78% 55%, rgba(176,110,243,0.6) 0%, transparent 100%),
    radial-gradient(1px 1px at 34% 44%, rgba(34,211,238,0.4) 0%, transparent 100%),
    radial-gradient(2px 2px at 55% 72%, rgba(255,255,255,0.25) 0%, transparent 100%),
    radial-gradient(2px 2px at 91% 18%, rgba(176,110,243,0.35) 0%, transparent 100%),
    radial-gradient(1px 1px at 3%  50%, rgba(255,255,255,0.4) 0%, transparent 100%),
    radial-gradient(1px 1px at 60% 25%, rgba(34,211,238,0.3) 0%, transparent 100%);
}

.nebula {
  position: fixed; pointer-events: none; z-index: 0;
  border-radius: 50%;
}
.nebula-1 { width: 70vw; height: 70vw; top: -20vw; left: -20vw; background: radial-gradient(ellipse, rgba(176,110,243,0.06) 0%, transparent 70%); }
.nebula-2 { width: 60vw; height: 60vw; bottom: -15vw; right: -15vw; background: radial-gradient(ellipse, rgba(34,211,238,0.05) 0%, transparent 70%); }

/* ── Header ── */
header {
  position: sticky; top: 0; z-index: 50;
  display: flex; align-items: center; justify-content: space-between;
  padding: 14px 20px;
  background: rgba(6,4,18,0.92);
  backdrop-filter: blur(20px);
  -webkit-backdrop-filter: blur(20px);
  border-bottom: 1px solid var(--border);
}

.logo { display: flex; align-items: center; gap: 11px; }
.logo-gem {
  width: 38px; height: 38px; border-radius: 11px;
  background: linear-gradient(135deg, var(--accent), var(--cyan));
  display: flex; align-items: center; justify-content: center;
  font-size: 18px; flex-shrink: 0;
  box-shadow: 0 0 20px rgba(176,110,243,0.4);
}
.logo-name {
  font-family: 'Orbitron', sans-serif;
  font-weight: 900; font-size: 13px; letter-spacing: 1.5px;
  background: linear-gradient(90deg, var(--accent), var(--cyan));
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  line-height: 1.2;
}
.logo-sub { font-size: 9px; color: var(--dim); letter-spacing: 3px; text-transform: uppercase; }

.key-btn {
  display: flex; align-items: center; gap: 6px;
  padding: 8px 14px; border-radius: 100px;
  border: 1px solid rgba(251,191,36,0.35);
  background: rgba(251,191,36,0.08);
  color: var(--gold); font-size: 12px; font-weight: 600;
  font-family: inherit; cursor: pointer;
  transition: all 0.2s;
}
.key-btn.active { border-color: rgba(52,211,153,0.35); background: rgba(52,211,153,0.08); color: var(--success); }

/* ── Bottom nav ── */
.bottom-nav {
  position: fixed; bottom: 0; left: 0; right: 0; z-index: 50;
  display: flex;
  background: rgba(6,4,18,0.95);
  backdrop-filter: blur(20px);
  -webkit-backdrop-filter: blur(20px);
  border-top: 1px solid var(--border);
  padding-bottom: var(--safe-bottom);
}

.nav-item {
  flex: 1; display: flex; flex-direction: column; align-items: center;
  padding: 10px 4px; gap: 4px;
  cursor: pointer; border: none; background: none;
  color: var(--dim); font-size: 9px; font-weight: 600;
  letter-spacing: 0.5px; text-transform: uppercase;
  font-family: inherit; transition: color 0.2s;
}
.nav-item .nav-icon { font-size: 20px; line-height: 1; }
.nav-item.active { color: var(--accent); }
.nav-item.active .nav-icon { filter: drop-shadow(0 0 6px var(--accent)); }

/* ── Pages ── */
.page { display: none; padding: 20px 18px 120px; position: relative; z-index: 1; }
.page.active { display: block; animation: fadein 0.25s ease; }
@keyframes fadein { from { opacity:0; transform:translateY(8px); } to { opacity:1; transform:translateY(0); } }

/* ── Typography ── */
.page-title {
  font-family: 'Orbitron', sans-serif;
  font-size: 20px; font-weight: 900; color: #fff;
  margin-bottom: 6px; line-height: 1.2;
}
.page-desc { font-size: 13px; color: var(--dim); line-height: 1.6; margin-bottom: 22px; }

/* ── Cards ── */
.card {
  background: var(--card);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  padding: 20px; margin-bottom: 14px;
}

.card-accent {
  border-color: rgba(176,110,243,0.3);
  position: relative; overflow: hidden;
}
.card-accent::before {
  content: ''; position: absolute; top: 0; left: 0; right: 0; height: 2px;
  background: linear-gradient(90deg, var(--accent), var(--cyan));
}

/* ── Form fields ── */
.field { margin-bottom: 16px; }
.field:last-child { margin-bottom: 0; }

.field label {
  display: block;
  font-size: 10px; font-weight: 700; letter-spacing: 1.5px;
  text-transform: uppercase; color: var(--dim);
  margin-bottom: 8px;
}

.field input,
.field select,
.field textarea {
  width: 100%;
  background: rgba(255,255,255,0.04);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 14px 16px;
  color: var(--text);
  font-family: 'DM Sans', sans-serif;
  font-size: 15px; /* 15px prevents iOS zoom */
  line-height: 1.4;
  outline: none;
  -webkit-appearance: none;
  appearance: none;
  resize: none;
  transition: border-color 0.2s;
}
.field input:focus,
.field select:focus,
.field textarea:focus {
  border-color: rgba(176,110,243,0.6);
  background: rgba(176,110,243,0.04);
}
.field select { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%237c6ea8' stroke-width='2' fill='none' stroke-linecap='round'/%3E%3C/svg%3E"); background-repeat: no-repeat; background-position: right 16px center; padding-right: 44px; }
.field select option { background: var(--card); }

.field-row { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }

/* ── Buttons ── */
.btn {
  display: inline-flex; align-items: center; justify-content: center; gap: 8px;
  padding: 16px 24px; border-radius: 14px;
  font-family: 'Orbitron', sans-serif;
  font-size: 12px; font-weight: 700; letter-spacing: 1px;
  border: none; cursor: pointer; width: 100%;
  transition: transform 0.15s, box-shadow 0.15s;
  -webkit-user-select: none; user-select: none;
}
.btn:active { transform: scale(0.97); }

.btn-primary {
  background: linear-gradient(135deg, var(--accent), #7c3aed);
  color: #fff;
  box-shadow: 0 4px 20px rgba(176,110,243,0.3);
}
.btn-primary:active { box-shadow: 0 2px 10px rgba(176,110,243,0.2); }

.btn-gold {
  background: linear-gradient(135deg, var(--gold), #d97706);
  color: #000; font-weight: 900;
  box-shadow: 0 4px 20px rgba(251,191,36,0.25);
}

.btn-secondary {
  background: rgba(255,255,255,0.05);
  border: 1px solid var(--border);
  color: var(--text); font-size: 11px;
  padding: 13px 20px;
}

.btn-cyan {
  background: linear-gradient(135deg, var(--cyan), #0891b2);
  color: #000; font-weight: 700;
}

.btn-row { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 12px; }
.btn-row-3 { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 8px; margin-top: 12px; }
.btn-full { margin-top: 12px; }

.btn:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }

/* ── Output ── */
.output-box {
  font-size: 14px; line-height: 1.8;
  color: var(--text); white-space: pre-wrap;
  word-break: break-word;
  -webkit-user-select: text; user-select: text;
}

.output-label {
  font-size: 9px; font-weight: 700; letter-spacing: 2px;
  text-transform: uppercase; color: var(--accent);
  margin-bottom: 14px;
}

/* ── Image section ── */
.img-section {
  background: rgba(176,110,243,0.04);
  border: 1px solid rgba(176,110,243,0.18);
  border-radius: 14px; padding: 18px; margin-top: 16px;
}
.img-title {
  font-size: 9px; font-weight: 700; letter-spacing: 2px;
  text-transform: uppercase; color: var(--accent); margin-bottom: 14px;
}
.mode-pills { display: flex; gap: 8px; margin-bottom: 16px; }
.mode-pill {
  flex: 1; padding: 10px; border-radius: 10px; text-align: center;
  font-size: 11px; font-weight: 600; border: 1px solid var(--border);
  background: none; color: var(--dim); font-family: inherit; cursor: pointer;
  transition: all 0.2s;
}
.mode-pill.on { background: rgba(176,110,243,0.12); border-color: rgba(176,110,243,0.4); color: var(--accent); }

.prompt-display {
  background: rgba(255,255,255,0.03);
  border: 1px solid var(--border); border-radius: 10px;
  padding: 14px; font-size: 12px; line-height: 1.7;
  color: var(--text); white-space: pre-wrap;
  -webkit-user-select: text; user-select: text;
  margin-bottom: 12px;
}

.dalle-preview {
  border-radius: 12px; overflow: hidden;
  border: 1px solid var(--border);
  min-height: 80px; display: flex; align-items: center; justify-content: center;
  background: rgba(255,255,255,0.02); margin-bottom: 12px;
}
.dalle-preview img { width: 100%; display: block; border-radius: 12px; }
.dalle-msg { font-size: 12px; color: var(--dim); padding: 20px; text-align: center; line-height: 1.5; }

.notice-box {
  background: rgba(251,191,36,0.06);
  border: 1px solid rgba(251,191,36,0.2);
  border-radius: 10px; padding: 12px 14px;
  font-size: 12px; color: #c4a44a; line-height: 1.6; margin-bottom: 12px;
}

/* ── Home cards ── */
.tool-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-bottom: 24px; }
.tool-card {
  background: var(--card); border: 1px solid var(--border);
  border-radius: 14px; padding: 18px; cursor: pointer;
  transition: border-color 0.2s, transform 0.15s;
  -webkit-user-select: none; user-select: none;
}
.tool-card:active { transform: scale(0.97); border-color: rgba(176,110,243,0.4); }
.tool-emoji { font-size: 26px; margin-bottom: 10px; }
.tool-name { font-family: 'Orbitron', sans-serif; font-size: 11px; font-weight: 700; color: #fff; margin-bottom: 4px; }
.tool-desc { font-size: 11px; color: var(--dim); line-height: 1.4; }

.badge {
  display: inline-flex; align-items: center; gap: 6px;
  padding: 5px 14px; border-radius: 100px;
  background: linear-gradient(90deg, rgba(251,191,36,0.1), rgba(176,110,243,0.1));
  border: 1px solid rgba(251,191,36,0.25);
  font-size: 10px; color: var(--gold); font-weight: 600;
  letter-spacing: 1px; margin-bottom: 18px;
}

.how-box {
  background: rgba(251,191,36,0.04);
  border: 1px solid rgba(251,191,36,0.18);
  border-radius: 14px; padding: 18px;
}
.how-step { display: flex; gap: 12px; margin-bottom: 14px; align-items: flex-start; }
.how-step:last-child { margin-bottom: 0; }
.how-num {
  width: 26px; height: 26px; border-radius: 8px; flex-shrink: 0;
  background: linear-gradient(135deg, var(--gold), #d97706);
  display: flex; align-items: center; justify-content: center;
  font-family: 'Orbitron', sans-serif; font-size: 11px; font-weight: 900; color: #000;
}
.how-text { font-size: 13px; color: #c4a44a; line-height: 1.6; padding-top: 3px; }
.how-text strong { color: var(--gold); }
.how-text a { color: var(--cyan); text-decoration: none; }

.divider {
  display: flex; align-items: center; gap: 12px;
  margin: 22px 0; color: var(--dim);
  font-size: 9px; letter-spacing: 2px; text-transform: uppercase;
}
.divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: var(--border); }

/* ── Modal ── */
.modal-overlay {
  position: fixed; inset: 0; z-index: 200;
  background: rgba(0,0,0,0.8); backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  display: none; align-items: flex-end; justify-content: center;
}
.modal-overlay.open { display: flex; }
.modal-sheet {
  background: var(--card); border: 1px solid var(--border);
  border-radius: 24px 24px 0 0; padding: 28px 24px;
  padding-bottom: calc(28px + var(--safe-bottom));
  width: 100%; max-width: 500px;
  animation: slideup 0.3s ease;
}
@keyframes slideup { from { transform: translateY(100%); } to { transform: translateY(0); } }
.modal-handle { width: 40px; height: 4px; background: var(--border); border-radius: 2px; margin: 0 auto 20px; }
.modal-title { font-family: 'Orbitron', sans-serif; font-size: 16px; font-weight: 900; color: #fff; margin-bottom: 8px; }
.modal-desc { font-size: 13px; color: var(--dim); line-height: 1.6; margin-bottom: 18px; }

/* ── Toast ── */
.toast {
  position: fixed; bottom: calc(80px + var(--safe-bottom)); left: 50%;
  transform: translateX(-50%);
  padding: 12px 22px; border-radius: 100px;
  font-weight: 700; font-size: 12px; letter-spacing: 0.5px;
  z-index: 300; white-space: nowrap; pointer-events: none;
  opacity: 0; transition: opacity 0.3s;
}
.toast.show { opacity: 1; }
.toast.gold { background: linear-gradient(135deg, var(--gold), #d97706); color: #000; }
.toast.green { background: linear-gradient(135deg, var(--success), #059669); color: #000; }

/* ── Spinner ── */
.spin {
  width: 16px; height: 16px; border: 2px solid rgba(255,255,255,0.25);
  border-top-color: #fff; border-radius: 50%;
  animation: spinning 0.7s linear infinite; display: inline-block;
}
@keyframes spinning { to { transform: rotate(360deg); } }

/* ── Brand settings page ── */
.settings-link {
  display: flex; align-items: center; justify-content: space-between;
  padding: 16px; background: var(--card); border: 1px solid var(--border);
  border-radius: 14px; margin-bottom: 10px; cursor: pointer;
  font-size: 14px; color: var(--text); transition: border-color 0.2s;
}
.settings-link:active { border-color: rgba(176,110,243,0.4); }
.settings-link-right { color: var(--dim); font-size: 18px; }

.status-row { display: flex; align-items: center; gap: 8px; }
.pulse-dot { width: 7px; height: 7px; background: var(--success); border-radius: 50%; animation: pulsedot 2s infinite; }
@keyframes pulsedot { 0%,100%{opacity:1;transform:scale(1);}50%{opacity:.4;transform:scale(.7);} }
</style>
</head>
<body>
<div class="stars"></div>
<div class="nebula nebula-1"></div>
<div class="nebula nebula-2"></div>

<!-- Toast -->
<div class="toast" id="toast"></div>

<!-- API Key Modal -->
<div class="modal-overlay" id="key-modal">
  <div class="modal-sheet">
    <div class="modal-handle"></div>
    <div class="modal-title">OpenAI API Key</div>
    <div class="modal-desc">Used only in this session for DALL-E 3 image generation. Never stored or shared anywhere.</div>
    <div class="field">
      <label>API Key</label>
      <input type="password" id="key-input" placeholder="sk-..." autocomplete="off" spellcheck="false">
    </div>
    <div class="btn-row" style="margin-top:16px;">
      <button class="btn btn-primary" onclick="saveKey()">Save Key</button>
      <button class="btn btn-secondary" onclick="closeKeyModal()">Cancel</button>
    </div>
    <div style="font-size:11px;color:var(--dim);margin-top:14px;text-align:center;">
      Get one free at <a href="https://platform.openai.com/api-keys" target="_blank" style="color:var(--cyan);">platform.openai.com</a>
    </div>
  </div>
</div>

<!-- Header -->
<header>
  <div class="logo">
    <div class="logo-gem">🌌</div>
    <div>
      <div class="logo-name">COSMIC EMPIRE</div>
      <div class="logo-sub">Marketing Agent</div>
    </div>
  </div>
  <button class="key-btn" id="key-btn" onclick="openKeyModal()">🔑 <span id="key-label">Add Key</span></button>
</header>

<!-- Pages -->

<!-- HOME -->
<div class="page active" id="page-home">
  <div class="badge">⭐ Cosmic Empire HQ</div>
  <div class="page-title">Marketing Agent</div>
  <div class="page-desc">Generate copy, create visuals, and send tasks to Cowork — all from your phone.</div>

  <div class="tool-grid">
    <div class="tool-card" onclick="goTo('etsy')"><div class="tool-emoji">🏪</div><div class="tool-name">Etsy Listing</div><div class="tool-desc">SEO copy + mockup</div></div>
    <div class="tool-card" onclick="goTo('social')"><div class="tool-emoji">📱</div><div class="tool-name">Social Posts</div><div class="tool-desc">Captions + visual</div></div>
    <div class="tool-card" onclick="goTo('email')"><div class="tool-emoji">📧</div><div class="tool-name">Email Campaign</div><div class="tool-desc">Sequences + banner</div></div>
    <div class="tool-card" onclick="goTo('ads')"><div class="tool-emoji">🎯</div><div class="tool-name">Ad Copy</div><div class="tool-desc">A/B variants + creative</div></div>
    <div class="tool-card" onclick="goTo('calendar')" style="grid-column:1/-1;"><div class="tool-emoji">📅</div><div class="tool-name">Content Calendar</div><div class="tool-desc">Full plan + Cowork execution file</div></div>
  </div>

  <div class="divider">How It Works</div>
  <div class="how-box">
    <div class="how-step"><div class="how-num">1</div><div class="how-text">Pick a tool → fill in details → tap <strong>Generate</strong></div></div>
    <div class="how-step"><div class="how-num">2</div><div class="how-text">For images: use <strong>Gemini</strong> (copy prompt → paste into <a href="https://gemini.google.com/app" target="_blank">Gemini</a>) or add OpenAI key for instant <strong>DALL-E 3</strong></div></div>
    <div class="how-step"><div class="how-num">3</div><div class="how-text">Tap <strong>🚀 Send to Cowork</strong> → save file → drop in Cowork folder → Cowork posts automatically via Chrome</div></div>
  </div>

  <div class="divider">Status</div>
  <div class="card">
    <div class="status-row" style="margin-bottom:10px;">
      <div class="pulse-dot"></div>
      <span style="font-size:13px;font-weight:600;color:var(--success);">AI Agent Active</span>
    </div>
    <div style="font-size:12px;color:var(--dim);line-height:1.6;">Brand: <strong style="color:var(--text);">Cosmic Empire HQ</strong> · AI/Business Digital Products · cosmicempirehq.etsy.com</div>
  </div>
</div>

<!-- ETSY -->
<div class="page" id="page-etsy">
  <div class="page-title">🏪 Etsy Listing</div>
  <div class="page-desc">SEO-optimized title, description, and 13 tags — plus a product mockup image.</div>
  <div class="card">
    <div class="field"><label>Product Name / Idea</label><input type="text" id="e-product" placeholder="e.g. 50 ChatGPT prompts for freelancers"></div>
    <div class="field-row">
      <div class="field"><label>Type</label>
        <select id="e-type">
          <option>AI Prompt Pack</option><option>Business Template</option>
          <option>Digital Guide</option><option>Bundle</option><option>Printable</option>
        </select>
      </div>
      <div class="field"><label>Price</label>
        <select id="e-price"><option>$5–$9</option><option>$10–$19</option><option>$20–$39</option><option>$40+</option></select>
      </div>
    </div>
    <div class="field"><label>Key Benefits</label><textarea id="e-benefits" rows="3" placeholder="e.g. Saves hours, works with free ChatGPT, instant download"></textarea></div>
    <div class="btn-full"><button class="btn btn-primary" id="btn-etsy" onclick="generate('etsy')">⚡ Generate Listing</button></div>
  </div>
  <div class="card card-accent" id="out-etsy" style="display:none;">
    <div class="output-label">✦ Generated Listing</div>
    <div class="output-box" id="out-etsy-text"></div>
    <div id="img-etsy"></div>
    <div class="btn-row-3">
      <button class="btn btn-secondary" onclick="copyOut('out-etsy-text')">📋 Copy</button>
      <button class="btn btn-secondary" onclick="generate('etsy')">↺ Redo</button>
      <button class="btn btn-gold" onclick="cowork('etsy')">🚀 Cowork</button>
    </div>
  </div>
</div>

<!-- SOCIAL -->
<div class="page" id="page-social">
  <div class="page-title">📱 Social Posts</div>
  <div class="page-desc">Captions for Instagram and X, plus a branded square visual.</div>
  <div class="card">
    <div class="field-row">
      <div class="field"><label>Platform</label>
        <select id="s-platform"><option>Instagram</option><option>X (Twitter)</option><option>Both</option></select>
      </div>
      <div class="field"><label>Variants</label>
        <select id="s-variants"><option value="1">1</option><option value="3" selected>3</option><option value="5">5</option></select>
      </div>
    </div>
    <div class="field"><label>Post Goal</label>
      <select id="s-goal">
        <option>Drive Etsy shop traffic</option><option>Promote a specific product</option>
        <option>Build brand awareness</option><option>Educate / provide value</option><option>Announce a sale</option>
      </select>
    </div>
    <div class="field"><label>Topic or Product</label><input type="text" id="s-topic" placeholder="e.g. AI prompt pack for freelancers"></div>
    <div class="field"><label>Hook Style</label>
      <select id="s-hook"><option>Bold statement</option><option>Question</option><option>Shocking stat</option><option>Story / personal</option><option>List / tips</option></select>
    </div>
    <div class="btn-full"><button class="btn btn-primary" id="btn-social" onclick="generate('social')">⚡ Generate Posts</button></div>
  </div>
  <div class="card card-accent" id="out-social" style="display:none;">
    <div class="output-label">✦ Generated Posts</div>
    <div class="output-box" id="out-social-text"></div>
    <div id="img-social"></div>
    <div class="btn-row-3">
      <button class="btn btn-secondary" onclick="copyOut('out-social-text')">📋 Copy</button>
      <button class="btn btn-secondary" onclick="generate('social')">↺ Redo</button>
      <button class="btn btn-gold" onclick="cowork('social')">🚀 Cowork</button>
    </div>
  </div>
</div>

<!-- EMAIL -->
<div class="page" id="page-email">
  <div class="page-title">📧 Email Campaign</div>
  <div class="page-desc">Full email sequences plus a 16:9 branded header banner.</div>
  <div class="card">
    <div class="field"><label>Campaign Type</label>
      <select id="em-type">
        <option>Welcome sequence</option><option>Product launch announcement</option>
        <option>Limited-time sale</option><option>Re-engagement</option><option>New listing announcement</option>
      </select>
    </div>
    <div class="field"><label>Number of Emails</label>
      <select id="em-count"><option value="1">1 email</option><option value="3" selected>3-email sequence</option><option value="5">5-email sequence</option></select>
    </div>
    <div class="field"><label>Product / Offer</label><input type="text" id="em-product" placeholder="e.g. Ultimate AI Business Bundle"></div>
    <div class="field"><label>Key Angle</label><textarea id="em-angle" rows="3" placeholder="e.g. Help entrepreneurs save time using AI tools"></textarea></div>
    <div class="btn-full"><button class="btn btn-primary" id="btn-email" onclick="generate('email')">⚡ Generate Campaign</button></div>
  </div>
  <div class="card card-accent" id="out-email" style="display:none;">
    <div class="output-label">✦ Email Sequence</div>
    <div class="output-box" id="out-email-text"></div>
    <div id="img-email"></div>
    <div class="btn-row-3">
      <button class="btn btn-secondary" onclick="copyOut('out-email-text')">📋 Copy</button>
      <button class="btn btn-secondary" onclick="generate('email')">↺ Redo</button>
      <button class="btn btn-gold" onclick="cowork('email')">🚀 Cowork</button>
    </div>
  </div>
</div>

<!-- ADS -->
<div class="page" id="page-ads">
  <div class="page-title">🎯 Ad Copy</div>
  <div class="page-desc">High-converting A/B copy variants plus a 16:9 ad creative image.</div>
  <div class="card">
    <div class="field"><label>Platform</label>
      <select id="a-platform"><option>Meta (Facebook + Instagram)</option><option>Pinterest Ads</option><option>Both</option></select>
    </div>
    <div class="field"><label>Ad Objective</label>
      <select id="a-objective"><option>Drive Etsy shop visits</option><option>Promote specific product</option><option>Grow email list</option><option>Brand awareness</option></select>
    </div>
    <div class="field"><label>Product / Offer</label><input type="text" id="a-product" placeholder="e.g. 100 ChatGPT prompts — $9.99"></div>
    <div class="field"><label>Pain Point to Address</label><input type="text" id="a-pain" placeholder="e.g. Wasting hours on content"></div>
    <div class="field"><label>A/B Variants</label>
      <select id="a-variants"><option value="2">2 variants</option><option value="3" selected>3 variants</option></select>
    </div>
    <div class="btn-full"><button class="btn btn-primary" id="btn-ads" onclick="generate('ads')">⚡ Generate Ad Copy</button></div>
  </div>
  <div class="card card-accent" id="out-ads" style="display:none;">
    <div class="output-label">✦ Ad Copy Variants</div>
    <div class="output-box" id="out-ads-text"></div>
    <div id="img-ads"></div>
    <div class="btn-row-3">
      <button class="btn btn-secondary" onclick="copyOut('out-ads-text')">📋 Copy</button>
      <button class="btn btn-secondary" onclick="generate('ads')">↺ Redo</button>
      <button class="btn btn-gold" onclick="cowork('ads')">🚀 Cowork</button>
    </div>
  </div>
</div>

<!-- CALENDAR -->
<div class="page" id="page-calendar">
  <div class="page-title">📅 Content Calendar</div>
  <div class="page-desc">Full structured content plan with a ready-to-run Cowork task file.</div>
  <div class="card">
    <div class="field-row">
      <div class="field"><label>Length</label>
        <select id="c-length"><option>1 week</option><option>2 weeks</option><option>1 month</option></select>
      </div>
      <div class="field"><label>Frequency</label>
        <select id="c-freq"><option>Daily</option><option>5x per week</option><option>3x per week</option></select>
      </div>
    </div>
    <div class="field"><label>Platforms</label>
      <select id="c-platforms"><option>Instagram + X</option><option>Instagram + Pinterest</option><option>All platforms</option><option>Instagram only</option></select>
    </div>
    <div class="field"><label>Focus Goal</label>
      <select id="c-goal"><option>Drive Etsy sales</option><option>Grow followers</option><option>Build email list</option><option>Balanced</option></select>
    </div>
    <div class="field"><label>Upcoming Promotions (optional)</label><input type="text" id="c-promos" placeholder="e.g. 50% off sale next Friday"></div>
    <div class="btn-full"><button class="btn btn-primary" id="btn-calendar" onclick="generate('calendar')">⚡ Generate Calendar</button></div>
  </div>
  <div class="card card-accent" id="out-calendar" style="display:none;">
    <div class="output-label">✦ Content Calendar</div>
    <div class="output-box" id="out-calendar-text"></div>
    <div class="btn-row-3">
      <button class="btn btn-secondary" onclick="copyOut('out-calendar-text')">📋 Copy</button>
      <button class="btn btn-secondary" onclick="generate('calendar')">↺ Redo</button>
      <button class="btn btn-gold" onclick="cowork('calendar')">🚀 Cowork</button>
    </div>
  </div>
</div>

<!-- Bottom Nav -->
<nav class="bottom-nav">
  <button class="nav-item active" data-page="home" onclick="goTo('home')"><span class="nav-icon">🏠</span>Home</button>
  <button class="nav-item" data-page="etsy" onclick="goTo('etsy')"><span class="nav-icon">🏪</span>Etsy</button>
  <button class="nav-item" data-page="social" onclick="goTo('social')"><span class="nav-icon">📱</span>Social</button>
  <button class="nav-item" data-page="email" onclick="goTo('email')"><span class="nav-icon">📧</span>Email</button>
  <button class="nav-item" data-page="ads" onclick="goTo('ads')"><span class="nav-icon">🎯</span>Ads</button>
  <button class="nav-item" data-page="calendar" onclick="goTo('calendar')"><span class="nav-icon">📅</span>Calendar</button>
</nav>

<script>
// ── State ──
let openaiKey = '';
let imgPrompts = {};
let imgUrls = {};

// ── Navigation ──
function goTo(page) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
  document.getElementById('page-' + page).classList.add('active');
  document.querySelector('[data-page="' + page + '"]').classList.add('active');
  window.scrollTo(0, 0);
}

// ── Key modal ──
function openKeyModal() { document.getElementById('key-modal').classList.add('open'); }
function closeKeyModal() { document.getElementById('key-modal').classList.remove('open'); }
function saveKey() {
  const val = document.getElementById('key-input').value.trim();
  if (!val.startsWith('sk-')) { alert('Key must start with sk-'); return; }
  openaiKey = val;
  document.getElementById('key-btn').classList.add('active');
  document.getElementById('key-label').textContent = 'Key ✓';
  closeKeyModal();
  showToast('green', '✦ OpenAI key saved');
}
document.getElementById('key-modal').addEventListener('click', function(e) {
  if (e.target === this) closeKeyModal();
});

// ── Toast ──
function showToast(type, msg) {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.className = 'toast ' + type + ' show';
  setTimeout(() => t.className = 'toast ' + type, 3000);
}

// ── Claude API ──
async function callClaude(prompt) {
  const res = await fetch('https://api.anthropic.com/v1/messages', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'anthropic-version': '2023-06-01',
      'anthropic-dangerous-direct-browser-access': 'true'
    },
    body: JSON.stringify({
      model: 'claude-sonnet-4-20250514',
      max_tokens: 1500,
      messages: [{ role: 'user', content: prompt }]
    })
  });
  if (!res.ok) throw new Error('API error ' + res.status);
  const d = await res.json();
  if (d.error) throw new Error(d.error.message);
  return d.content[0].text;
}

// ── DALL-E API ──
async function callDalle(prompt, size) {
  if (!openaiKey) throw new Error('no_key');
  const res = await fetch('https://api.openai.com/v1/images/generations', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + openaiKey },
    body: JSON.stringify({ model: 'dall-e-3', prompt, n: 1, size, quality: 'hd' })
  });
  const d = await res.json();
  if (d.error) throw new Error(d.error.message);
  return d.data[0].url;
}

// ── Brand context ──
function getBrand() {
  return {
    name: 'Cosmic Empire HQ',
    niche: 'AI tools & business growth for entrepreneurs',
    audience: 'Entrepreneurs, side hustlers, small business owners',
    tone: 'empowering and motivational',
    visual: 'cosmic and futuristic, deep space purples and cyans, glowing star fields, dark backgrounds'
  };
}

// ── Build prompts ──
function buildCopyPrompt(type) {
  const b = getBrand();
  const base = 'Brand: ' + b.name + ' | Niche: ' + b.niche + ' | Audience: ' + b.audience + ' | Tone: ' + b.tone + ' | Shop: cosmicempirehq.etsy.com';
  const g = id => (document.getElementById(id) || {}).value || '';

  if (type === 'etsy')
    return 'Expert Etsy SEO copywriter for digital products.\n' + base + '\nProduct: ' + (g('e-product')||'AI prompt pack') + ' | Type: ' + g('e-type') + ' | Price: ' + g('e-price') + ' | Benefits: ' + (g('e-benefits')||'saves time, easy to use, instant download') + '\nProvide: 1. TITLE (140 chars max, keyword-first) 2. DESCRIPTION (3-4 paragraphs, keywords, CTA) 3. TAGS (13 comma-separated, under 20 chars each) 4. SUGGESTED PRICE if off. Use clear headers.';

  if (type === 'social')
    return 'Social media expert for digital product sellers.\n' + base + '\nWrite ' + (g('s-variants')||'3') + ' post(s) for ' + g('s-platform') + '. Goal: ' + g('s-goal') + '. Topic: ' + (g('s-topic')||'AI productivity') + '. Hook: ' + g('s-hook') + '.\nEach post: full caption with emojis & hashtags + visual description. Number each variant clearly.';

  if (type === 'email')
    return 'Email marketing expert for digital products.\n' + base + '\nWrite a ' + (g('em-count')||'3') + '-email ' + g('em-type') + '. Product: ' + (g('em-product')||'AI Business Bundle') + '. Angle: ' + (g('em-angle')||'save time with AI') + '.\nEach email: subject line + A/B variant, preview text, full body. Number and separate clearly.';

  if (type === 'ads')
    return 'Direct response copywriter for digital product ads.\n' + base + '\nWrite ' + (g('a-variants')||'3') + ' ad variants for ' + g('a-platform') + '. Objective: ' + g('a-objective') + '. Product: ' + (g('a-product')||'AI prompt packs') + '. Pain: ' + (g('a-pain')||'wasting time') + '.\nEach: headline under 40 chars, body under 125 chars, CTA. Label A/B/C.';

  if (type === 'calendar')
    return 'Content strategist for Etsy digital product sellers.\n' + base + '\nCreate a ' + g('c-length') + ' calendar, ' + g('c-freq') + ', for ' + g('c-platforms') + '. Goal: ' + g('c-goal') + '.' + (g('c-promos') ? ' Promos: ' + g('c-promos') : '') + '\nEach entry: day/date, platform, content type, topic/hook, goal. Clean structured format.';
}

const imgSizes = { etsy:'1024x1024', social:'1024x1024', email:'1792x1024', ads:'1792x1024' };
const imgFormats = { etsy:'square 1:1 product mockup', social:'square 1:1 Instagram post graphic', email:'wide 16:9 email header banner', ads:'wide 16:9 digital ad creative' };

function buildImgPromptText(type, content) {
  return 'Create a detailed DALL-E 3 image generation prompt for a ' + imgFormats[type] + '.\nVisual style: ' + getBrand().visual + '\nContext: ' + content.substring(0,280) + '\nRules: NO text or words in image. Professional, high quality.\nRespond with ONLY the prompt text, nothing else.';
}

// ── Image section HTML ──
function renderImgSection(type, prompt) {
  imgPrompts[type] = prompt;
  const el = document.getElementById('img-' + type);
  if (!el) return;
  el.innerHTML = `
    <div class="img-section">
      <div class="img-title">🎨 Visual Creator</div>
      <div class="mode-pills">
        <button class="mode-pill on" id="mpg-${type}" onclick="setMode('${type}','gemini')">✨ Gemini</button>
        <button class="mode-pill" id="mpd-${type}" onclick="setMode('${type}','dalle')">⚡ DALL-E 3</button>
      </div>
      <div id="mp-gemini-${type}">
        <div class="prompt-display" id="gp-${type}">${prompt}</div>
        <div class="btn-row">
          <button class="btn btn-secondary" onclick="copyPrompt('${type}')">📋 Copy Prompt</button>
          <a href="https://gemini.google.com/app" target="_blank" class="btn btn-cyan" style="text-decoration:none;flex:1;justify-content:center;">Open Gemini →</a>
        </div>
        <div style="font-size:11px;color:var(--dim);margin-top:10px;line-height:1.5;">Copy prompt → paste into Gemini → generate → save → include in Cowork task.</div>
      </div>
      <div id="mp-dalle-${type}" style="display:none;">
        ${!openaiKey ? '<div class="notice-box">⚠️ Tap "Add Key" at the top to enable DALL-E 3 auto-generation.</div>' : ''}
        <div class="dalle-preview" id="dp-${type}">
          <div class="dalle-msg">Tap "Generate Image" to create your visual with DALL-E 3 HD</div>
        </div>
        <div id="dalle-err-${type}" style="font-size:12px;color:var(--danger);margin-bottom:10px;display:none;"></div>
        <div class="btn-full" style="margin-top:0;">
          <button class="btn btn-primary" id="btn-di-${type}" onclick="runDalle('${type}')">⚡ Generate Image</button>
        </div>
        <div id="dl-btn-${type}" style="display:none;margin-top:10px;">
          <a id="dl-link-${type}" class="btn btn-secondary" style="text-decoration:none;display:flex;justify-content:center;" download="cosmic-empire-${type}.png" target="_blank">⬇ Download Image</a>
        </div>
      </div>
    </div>`;
}

function setMode(type, mode) {
  const isG = mode === 'gemini';
  document.getElementById('mpg-' + type).classList.toggle('on', isG);
  document.getElementById('mpd-' + type).classList.toggle('on', !isG);
  document.getElementById('mp-gemini-' + type).style.display = isG ? 'block' : 'none';
  document.getElementById('mp-dalle-' + type).style.display = isG ? 'none' : 'block';
}

function copyPrompt(type) {
  const t = document.getElementById('gp-' + type)?.textContent;
  if (t) { navigator.clipboard.writeText(t).catch(()=>{}); showToast('green','✦ Prompt copied — paste into Gemini'); }
}

async function runDalle(type) {
  if (!openaiKey) { openKeyModal(); return; }
  const prompt = imgPrompts[type]; if (!prompt) return;
  const btn = document.getElementById('btn-di-' + type);
  const preview = document.getElementById('dp-' + type);
  const errEl = document.getElementById('dalle-err-' + type);
  btn.disabled = true;
  btn.innerHTML = '<span class="spin"></span> &nbsp;Generating HD Image...';
  preview.innerHTML = '<div class="dalle-msg">🎨 DALL-E 3 is creating your image...</div>';
  errEl.style.display = 'none';
  try {
    const url = await callDalle(prompt, imgSizes[type]);
    imgUrls[type] = url;
    preview.innerHTML = '<img src="' + url + '" alt="Generated visual">';
    const dlBtn = document.getElementById('dl-btn-' + type);
    const dlLink = document.getElementById('dl-link-' + type);
    dlLink.href = url; dlBtn.style.display = 'block';
    showToast('green','✦ Image generated!');
  } catch(e) {
    if (e.message === 'no_key') { openKeyModal(); }
    else { errEl.textContent = 'Error: ' + e.message; errEl.style.display = 'block'; }
    preview.innerHTML = '<div class="dalle-msg">Generation failed — try again.</div>';
  }
  btn.disabled = false; btn.innerHTML = '⚡ Generate Image';
}

// ── Main generate ──
async function generate(type) {
  const btn = document.getElementById('btn-' + type);
  const outCard = document.getElementById('out-' + type);
  const outText = document.getElementById('out-' + type + '-text');
  const imgEl = document.getElementById('img-' + type);
  const hasVisual = ['etsy','social','email','ads'].includes(type);

  btn.disabled = true;
  btn.innerHTML = '<span class="spin"></span> &nbsp;Generating...';
  outCard.style.display = 'none';

  try {
    const result = await callClaude(buildCopyPrompt(type));
    outText.textContent = result;
    if (imgEl) imgEl.innerHTML = '';
    outCard.style.display = 'block';
    outCard.scrollIntoView({ behavior: 'smooth', block: 'start' });

    if (hasVisual) {
      if (imgEl) imgEl.innerHTML = '<div style="padding:12px;font-size:12px;color:var(--dim);">🎨 Building image prompt...</div>';
      try {
        const ip = await callClaude(buildImgPromptText(type, result));
        renderImgSection(type, ip);
      } catch(e) { if (imgEl) imgEl.innerHTML = ''; }
    }
  } catch(e) {
    outText.textContent = 'Error: ' + e.message;
    outCard.style.display = 'block';
  }

  btn.disabled = false;
  btn.innerHTML = '⚡ Generate';
}

// ── Copy output ──
function copyOut(id) {
  const t = document.getElementById(id)?.textContent;
  if (t) { navigator.clipboard.writeText(t).catch(()=>{}); showToast('green','✦ Copied to clipboard'); }
}

// ── Send to Cowork ──
function cowork(type) {
  const content = document.getElementById('out-' + type + '-text')?.textContent;
  if (!content) { showToast('gold','Generate content first'); return; }
  const ts = new Date().toISOString().replace(/[:.]/g,'-').slice(0,16);
  const gp = imgPrompts[type] || '';
  const imgNote = imgUrls[type]
    ? 'IMAGE: DALL-E image was generated — download it and include with this task.'
    : gp ? 'GEMINI IMAGE PROMPT (go to gemini.google.com/app, paste this, save image):\n' + gp
    : 'IMAGE: Create a branded visual to accompany this content.';

  const tasks = {
    etsy: 'COWORK TASK: Create Etsy Listing Draft\nBRAND: Cosmic Empire HQ\nSHOP: https://www.etsy.com/shop/cosmicempirehq\n\nSTEPS:\n1. Open Chrome → etsy.com → log in\n2. Shop Manager > Listings > Add a listing\n3. Enter TITLE, DESCRIPTION, TAGS from content below\n4. Set type: Digital Download\n5. Upload image per instructions below\n6. Save as DRAFT — do not publish\n\n' + imgNote + '\n\nLISTING CONTENT:\n' + content,
    social: 'COWORK TASK: Post to Social Media\nBRAND: Cosmic Empire HQ\n\nSTEPS:\n1. Instagram: click + > New Post > upload visual > paste Variant 1 caption > Post\n2. X/Twitter: compose > paste caption (trim to 280 chars) > Post\n3. Space posts 2+ hours apart\n\n' + imgNote + '\n\nCAPTIONS:\n' + content,
    email: 'COWORK TASK: Build Email Campaign\nBRAND: Cosmic Empire HQ\n\nSTEPS:\n1. Open email platform (Mailchimp/ConvertKit) → log in\n2. For each email: create → paste subject → paste body → set preview text → insert banner image\n3. Save ALL as DRAFTS — do not send without review\n\n' + imgNote + '\n\nEMAIL SEQUENCE:\n' + content,
    ads: 'COWORK TASK: Create Ad Campaigns\nBRAND: Cosmic Empire HQ\nDESTINATION: https://www.etsy.com/shop/cosmicempirehq\n\nSTEPS:\n1. Open Meta Ads Manager or Pinterest Ads → log in\n2. For each variant: new ad → paste headline → body copy → CTA → upload creative → set Etsy URL\n3. Save ALL as DRAFTS — do not publish without review\n\n' + imgNote + '\n\nAD COPY:\n' + content,
    calendar: 'COWORK TASK: Execute Content Calendar\nBRAND: Cosmic Empire HQ\n\nSTEPS:\n1. Work through each calendar entry in order\n2. Open Chrome to specified platform\n3. Write post from topic/hook, post or schedule at optimal time\n4. Instagram best times: 9-11am or 7-9pm\n\nCALENDAR:\n' + content
  };

  const filename = 'cowork-task-' + type + '-' + ts + '.txt';
  const blob = new Blob([tasks[type]||content], {type:'text/plain'});
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url; a.download = filename; a.click();
  URL.revokeObjectURL(url);
  showToast('gold','✦ ' + filename + ' saved');
}
</script>
</body>
</html>
