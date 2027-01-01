@set "LOONI_BAT=%~f0"&powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ([IO.File]::ReadAllText($env:LOONI_BAT) -split [char]10,2)[1]"&exit /b
$page = @'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Roblox Rejoiner</title>
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Crect width='16' height='16' rx='4' fill='%233d5f7e'/%3E%3Cpath d='M5 3.5v9h6.5' fill='none' stroke='%23f3f5f6' stroke-width='2.4'/%3E%3C/svg%3E">
<style>
:root {
  color-scheme: light dark;
  --ground: light-dark(#dfe3e6, #1c2025); --side: light-dark(#e7eaec, #20252a); --panel: light-dark(#eef0f1, #262b31);
  --well: light-dark(#dde1e4, #1c2025); --line: light-dark(#cbd1d6, #373e46); --press: light-dark(#e2e6e9, #30363d);
  --ink: light-dark(#28313a, #dce1e5); --soft: light-dark(#525d67, #9da7b0);
  --accent: light-dark(#3d5f7e, #8fb0cc); --on: light-dark(#f3f5f6, #17202a); --pick: light-dark(#ced9e2, #313e4a);
  --good: light-dark(#4d8a69, #6aa684); --wait: light-dark(#a67522, #cfa659); --bad: light-dark(#b0524b, #cf7a72); --badink: light-dark(#97403a, #e0958e);
  --off: light-dark(#c4cbd1, #3b434b); --hold: light-dark(#70859a, #6d7f90);
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);
  font: 15px/1.45 "Segoe UI Variable Text", "Segoe UI", system-ui, sans-serif;
  accent-color: var(--accent); scrollbar-color: var(--hold) transparent;
}
:root[data-theme=light] { color-scheme: light; }
:root[data-theme=dark] { color-scheme: dark; }
* { box-sizing: border-box; margin: 0; }
::selection { background: var(--pick); color: var(--ink); }
body { background: var(--ground); color: var(--ink); }
#app { display: grid; grid-template-columns: 216px minmax(0, 1fr); min-height: 100vh; }
aside { background: var(--side); border-right: 1px solid var(--line); padding: 24px 12px; display: flex; flex-direction: column; gap: 24px; position: sticky; top: 0; height: 100vh; }
.brand { font-size: 16px; font-weight: 600; padding: 0 12px; }
nav, .switches { display: grid; gap: 4px; }
.switches { margin-top: auto; }
main { padding: 28px 32px 88px; min-width: 0; max-width: 1480px; }
.head { display: flex; flex-wrap: wrap; gap: 16px 24px; align-items: center; justify-content: space-between; margin-bottom: 24px; }
.head > div:first-child { min-width: 0; flex: 1 1 320px; }
h1 { font-size: 28px; line-height: 1.2; font-weight: 600; text-wrap: balance; }
h2 { font-size: 17px; font-weight: 600; }
p, .soft { color: var(--soft); }
.head p { margin-top: 4px; max-width: 70ch; }
.row { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
button, summary.more {
  font: inherit; font-size: 14px; color: var(--ink); background: var(--panel); border: 1px solid var(--line); border-radius: 7px;
  padding: 7px 13px; cursor: pointer; white-space: nowrap; transition: background-color 120ms ease, transform 160ms var(--ease-out);
}
button:active:not(:disabled) { transform: scale(.97); }
button:focus-visible, summary:focus-visible, input:focus-visible, pre:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
button:disabled { opacity: .5; cursor: default; }
button.main { background: var(--accent); border-color: var(--accent); color: var(--on); font-weight: 600; }
button.danger { color: var(--badink); }
aside button { border-color: transparent; background: none; text-align: left; padding: 9px 12px; display: flex; align-items: center; gap: 10px; }
aside button[aria-current] { background: var(--pick); font-weight: 600; }
aside button svg { width: 18px; height: 18px; flex: none; }
.knob { margin-left: auto; width: 34px; height: 20px; border-radius: 10px; background: var(--hold); padding: 3px; transition: background-color 160ms ease; }
.knob::after { content: ""; display: block; width: 14px; height: 14px; border-radius: 50%; background: var(--panel); transition: transform 160ms var(--ease-out); }
[aria-checked=true] .knob { background: var(--accent); }
[aria-checked=true] .knob::after { transform: translateX(14px); }
.views { display: flex; border: 1px solid var(--line); border-radius: 7px; background: var(--panel); padding: 2px; }
.views button { border: 0; background: none; padding: 6px 12px; border-radius: 5px; }
.views button[aria-pressed=true] { background: var(--pick); font-weight: 600; }
@media (hover: hover) and (pointer: fine) {
  button:hover:not(:disabled), summary.more:hover { background: var(--press); }
  button.main:hover:not(:disabled) { background: color-mix(in srgb, var(--accent) 88%, var(--ink)); }
  aside button:hover:not([aria-current]) { background: var(--press); }
  aside button[aria-current]:hover, .views button[aria-pressed=true]:hover { background: var(--pick); }
  button.spoiler:hover { background: var(--hold); }
  button.link:hover:not(:disabled) { background: none; text-decoration: underline; text-underline-offset: 3px; }
}
button.spoiler { max-width: 100%; padding: 0 6px; border: 0; border-radius: 4px; font: inherit; vertical-align: bottom; overflow: hidden; text-overflow: ellipsis; color: transparent; background: var(--off); user-select: none; }
button.spoiler.on { color: inherit; background: var(--well); user-select: text; }
button.link { padding: 0; border: 0; background: none; font: inherit; font-weight: 600; max-width: 100%; overflow: hidden; text-overflow: ellipsis; }
.mark { display: inline-flex; gap: 6px; align-items: center; font-size: 14px; white-space: nowrap; }
.mark svg { width: 16px; height: 16px; flex: none; }
.mark.bad { color: var(--badink); font-weight: 600; }
.cards { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; align-items: start; }
.card, .panel { background: var(--panel); border: 1px solid var(--line); border-radius: 10px; padding: 18px; min-width: 0; }
.card { display: flex; flex-direction: column; gap: 16px; }
.card.wrong { border-color: var(--bad); }
.top { display: flex; gap: 12px; align-items: start; justify-content: space-between; }
.top > div { min-width: 0; }
h2 + .name { margin-top: 5px; }
.card h2, .logs h2 { display: flex; min-width: 0; }
.acc { display: grid; grid-template-columns: minmax(0, 1fr) auto; gap: 4px 12px; align-items: center; }
.acc + .acc { border-top: 1px solid var(--line); padding-top: 14px; }
.acc > button { justify-self: end; }
.acc > .wide { grid-column: 1 / -1; }
.name { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.big { font-size: 26px; line-height: 1.25; font-weight: 600; font-variant-numeric: tabular-nums; }
.big.text { font-size: 20px; }
.facts { font-size: 14px; color: var(--soft); overflow-wrap: anywhere; }
.card > .row { margin-top: auto; }
.track { margin-top: 8px; }
.track svg { display: block; width: 100%; height: 12px; border-radius: 4px; background: var(--well); }
.track div { margin-top: 5px; font-size: 13px; color: var(--soft); font-variant-numeric: tabular-nums; }
details.menu { position: relative; }
summary { cursor: pointer; border-radius: 7px; }
summary.more { list-style: none; }
summary.more::-webkit-details-marker { display: none; }
details[open] > summary.more { background: var(--press); }
.drop { position: absolute; z-index: 5; right: 0; top: calc(100% + 4px); min-width: 168px; display: grid; padding: 4px; background: var(--panel); border: 1px solid var(--line); border-radius: 9px; box-shadow: 0 8px 24px rgb(0 0 0 / .2); transform-origin: top right; transition: opacity 150ms var(--ease-out), transform 150ms var(--ease-out); }
@starting-style { .drop { opacity: 0; transform: scale(.97); } }
.drop button { border: 0; background: none; text-align: left; border-radius: 6px; padding: 8px 10px; }
table { width: 100%; border-collapse: collapse; font-size: 14px; }
th { text-align: left; font-weight: 400; font-size: 13px; color: var(--soft); padding: 0 16px 10px 0; }
td { padding: 11px 16px 11px 0; border-top: 1px solid var(--line); vertical-align: middle; overflow-wrap: anywhere; }
td:last-child, th:last-child { padding-right: 0; }
.time { font-variant-numeric: tabular-nums; white-space: nowrap; }
.list td:nth-child(1), .list td:nth-child(2) { max-width: 190px; }
.list .day { width: 28%; min-width: 130px; }
.list .track { margin: 0; }
.list .row { flex-wrap: nowrap; justify-content: end; }
.picks { display: flex; flex-wrap: wrap; gap: 6px; flex: 1; min-width: 0; }
.picks button { display: inline-flex; gap: 8px; align-items: center; max-width: min(100%, 220px); }
.picks button span { overflow: hidden; text-overflow: ellipsis; }
.picks button[aria-pressed=true] { background: var(--pick); font-weight: 600; }
.picks svg, .step svg { width: 16px; height: 16px; flex: none; display: block; }
.step { padding: 9px 10px; }
.bar { display: flex; gap: 8px; align-items: start; margin-bottom: 16px; }
.one { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 16px; align-items: start; }
.one > .panel { display: grid; grid-template-columns: minmax(0, 1fr); gap: 14px; }
.screen { background: var(--well); border-radius: 8px; min-height: 220px; display: grid; place-items: center; overflow: hidden; }
.shot { display: block; width: 100%; }
.stats { display: grid; grid-template-columns: repeat(3, 1fr); margin: 0; font-variant-numeric: tabular-nums; }
.stats dt { font-size: 13px; color: var(--soft); }
.stats dd { margin: 0; }
.stats .full { color: var(--badink); font-weight: 600; }
pre { background: var(--well); border-radius: 8px; padding: 12px; height: 300px; overflow: auto; font: 12.5px/1.55 "Cascadia Mono", Consolas, monospace; white-space: pre-wrap; overflow-wrap: anywhere; }
.logs .panel { display: grid; grid-template-columns: minmax(0, 1fr); gap: 12px; }
.logs pre { height: max(240px, calc(50vh - 130px)); }
.logs .panel:only-child { grid-column: 1 / -1; }
.logs .panel:only-child pre { height: calc(100vh - 190px); }
.empty { padding: 72px 24px; text-align: center; }
.empty p { margin: 6px auto 0; max-width: 60ch; }
#say { position: fixed; z-index: 9; left: 50%; bottom: 24px; transform: translateX(-50%); width: max-content; max-width: min(680px, calc(100vw - 32px)); }
#say > div { display: flex; gap: 16px; align-items: center; padding: 12px 16px; background: var(--ink); color: var(--ground); border-radius: 9px; box-shadow: 0 8px 24px rgb(0 0 0 / .25); transition: opacity 200ms var(--ease-out), transform 200ms var(--ease-out); }
@starting-style { #say > div { opacity: 0; transform: translateY(100%); } }
#say span { min-width: 0; overflow-wrap: anywhere; }
#say button { background: none; border-color: currentColor; color: inherit; }
label { display: flex; gap: 16px; align-items: center; justify-content: space-between; padding: 10px 0; }
label.tall { display: block; }
label small { display: block; color: var(--soft); }
input { font: inherit; color: var(--ink); background: var(--well); border: 1px solid var(--line); border-radius: 7px; padding: 7px 10px; }
input::placeholder { color: var(--soft); opacity: 1; }
input[type=checkbox] { width: 18px; height: 18px; flex: none; }
input[type=number] { width: 84px; flex: none; }
label.tall input { width: 100%; margin-top: 6px; }
#plink { -webkit-text-security: disc; }
dialog { margin: auto; background: var(--panel); color: var(--ink); border: 1px solid var(--line); border-radius: 12px; padding: 22px; width: min(440px, calc(100vw - 32px)); max-width: none; box-shadow: 0 16px 48px rgb(0 0 0 / .3); }
dialog[open] { transition: opacity 200ms var(--ease-out), transform 200ms var(--ease-out); }
@starting-style { dialog[open] { opacity: 0; transform: scale(.97); } }
dialog::backdrop { background: rgb(12 16 20 / .5); }
dialog p { margin: 8px 0 20px; }
dialog .row { justify-content: end; }
@media (max-width: 1000px) {
  .one, .cards { grid-template-columns: minmax(0, 1fr); }
}
@media (max-width: 1120px) {
  table, tbody { display: block; }
  thead { display: none; }
  tr { display: block; padding: 12px 0; border-top: 1px solid var(--line); }
  tr:first-child { border-top: 0; padding-top: 0; }
  td { display: block; border: 0; padding: 3px 0; }
  .list td:nth-child(n) { max-width: none; }
  .list .day { width: auto; max-width: 420px; }
  .list .row { justify-content: start; margin-top: 6px; }
  .list .drop { right: auto; left: 0; }
}
@media (max-width: 860px) {
  #app { grid-template-columns: minmax(0, 1fr); grid-template-rows: auto 1fr; }
  aside { position: static; height: auto; border-right: 0; border-bottom: 1px solid var(--line); padding: 14px 16px; gap: 10px; }
  .brand { padding: 0; }
  nav, .switches { display: flex; flex-wrap: wrap; gap: 4px; margin: 0; }
  aside button { padding: 7px 10px; }
  aside nav svg { display: none; }
  main { padding: 20px 16px 88px; }
}
@media (pointer: coarse) {
  button, summary.more { min-height: 44px; }
  button.spoiler, button.link { min-height: 28px; }
}
@media (prefers-reduced-motion: reduce) {
  button:active:not(:disabled) { transform: none; }
  .knob::after { transition: none; }
  @starting-style { .drop, dialog[open], #say > div { transform: none; } }
}
</style>
</head>
<body>
<div id="app"></div>
<dialog id="box"><h2 id="boxhead"></h2><p id="boxtext"></p><form method="dialog" class="row"><button value="no">Cancel</button><button value="yes" class="main" id="boxyes"></button></form></dialog>
<dialog id="prefs"><h2 id="prefshead"></h2><form method="dialog" autocomplete="off">
<label>Restart Roblox if the screen freezes<input type="checkbox" id="pfreeze"></label>
<label>Post a daily summary on Discord<input type="checkbox" id="psummary"></label>
<label>Hours between restarts (0 = off)<input type="number" id="phours" min="0" max="168" step="any" required></label>
<label class="tall">New private server link<small id="plinkhint"></small><input id="plink" spellcheck="false" maxlength="1000" placeholder="Leave empty to keep the current one"></label>
<label id="pallrow"><span>Use all of these on every running instance</span><input type="checkbox" id="pall"></label>
<div class="row" style="margin-top:14px"><button type="button" id="pcancel">Cancel</button><button value="yes" class="main">Save</button></div></form></dialog>
<dialog id="keybox"><h2 id="keyhead"></h2><form method="dialog" autocomplete="off">
<label class="tall">Delta key<small>Press Get key in Delta, finish its page yourself, then paste the key here. It's saved and entered again by itself until Delta refuses it</small><input id="deltakey" spellcheck="false" maxlength="200" required></label>
<div class="row" style="margin-top:14px"><button type="button" id="keycancel">Cancel</button><button value="yes" class="main">Enter key</button></div></form></dialog>
<script>
const $ = (id) => document.getElementById(id);
const SVG = "http://www.w3.org/2000/svg";
const units = new Map(), busy = new Map(), waits = new Map();
const ward = new Map(), told = new Map(), shots = new Map();
const shown = new Set(), names = new Map(), displays = new Map();
let pattern = null;
let seen = [], found = true, said = ["", false], reached = 0, born = Date.now(), lost = false;

function h(tag, props, ...kids) {
  const el = ["svg", "path", "circle", "rect"].includes(tag) ? document.createElementNS(SVG, tag) : document.createElement(tag);
  for (const [k, v] of Object.entries(props || {})) if (v !== false && v != null) el.setAttribute(k, v === true ? "" : v);
  el.append(...kids.flat(Infinity).filter((k) => k !== false && k != null && k !== ""));
  return el;
}

function morph(old, now) {
  if (old.nodeType !== now.nodeType || old.nodeName !== now.nodeName) return old.replaceWith(now);
  if (old.nodeType === 3) { if (old.data !== now.data) old.data = now.data; return; }
  for (const { name } of [...old.attributes]) if (!now.hasAttribute(name) && !(name === "open" && old.nodeName === "DETAILS")) old.removeAttribute(name);
  for (const { name, value } of now.attributes) if (old.getAttribute(name) !== value) old.setAttribute(name, value);
  const key = (n) => n.dataset && n.dataset.key, kids = [...now.childNodes], keep = new Set(kids.map(key));
  kids.forEach((kid, i) => {
    let was = old.childNodes[i];
    if (key(kid)) {
      const same = [...old.childNodes].find((n) => key(n) === key(kid));
      if (same && same !== was) {
        while (old.childNodes[i] !== same && !keep.has(key(old.childNodes[i]) || 0)) old.childNodes[i].remove();
        if (old.childNodes[i] !== same) old.insertBefore(same, old.childNodes[i]);
      } else if (!same) return old.insertBefore(kid, was || null);
      was = same;
    } else if (was && key(was)) return old.insertBefore(kid, was);
    was ? morph(was, kid) : old.append(kid);
  });
  while (old.childNodes.length > kids.length) old.lastChild.remove();
}

const two = (n) => String(n).padStart(2, "0");
const clock = (s) => { s = Math.max(0, Math.floor(s)); return `${Math.floor(s / 3600)}:${two(Math.floor(s / 60) % 60)}:${two(s % 60)}`; };
const brief = (s) => clock(s).replace(/^0:0?/, "");
const span = (s) => { const m = Math.max(0, Math.floor(s / 60)); return m < 60 ? `${m}m` : m < 2880 ? `${Math.floor(m / 60)}h ${two(m % 60)}m` : `${Math.floor(m / 1440)} days`; };
const plural = (n, w) => `${n} ${w}${n === 1 ? "" : "s"}`;
const nowOf = (u) => u.s.updated + u.age + (Date.now() - u.at) / 1000;
const isStopped = (u) => u.s.did.text === "Stopped";
const isOpen = (u) => u && !isStopped(u) && u.age + (Date.now() - u.at) / 1000 < 20;
const isLive = (u) => isOpen(u) && !u.s.idle;
const title = (u) => (u.s.device && u.s.device !== "Roblox" ? u.s.device : u.s.index >= 0 ? `MuMu ${u.s.index}` : "This device");
const list = () => [...units.values()].sort((a, b) => a.s.index - b.s.index || (a.id < b.id ? -1 : 1));
const lively = () => list().filter(isLive);

const keyOf = (name) => name.replace(/^.* \((\w+)\)$/, "$1").toLowerCase();

function learn() {
  names.clear(); displays.clear();
  const add = (name) => { if (name && name !== "?") names.set(name.toLowerCase(), keyOf(name)).set(keyOf(name), keyOf(name)); };
  for (const { text } of seen) add((/^(\w{1,20}) \d+ \d+ -?\d+ [01]/.exec(text) || [])[1]);
  for (const u of units.values()) {
    for (const a of u.s.accounts) { add(a.name); if (a.display) displays.set(keyOf(a.name), a.display); }
    for (const [, who, what] of u.s.history) { add(who); add((/^Followed (.+?)(?: · .*)?$/.exec(what) || [])[1]); }
    if (u.s.party) for (const [, name] of u.s.party.mates) add(name);
    add((/^Following (.*?) - /.exec(u.s.mode) || /^(.*) is the main account, /.exec(u.s.mode) || [])[1]);
  }
  const all = [...names.keys()].sort((a, b) => b.length - a.length).map((n) => n.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  pattern = all.length ? new RegExp(`(?<!\\w)(${all.join("|")})(?!\\w)`, "gi") : null;
}

function spoiler(name, text = name) {
  const key = keyOf(name), on = shown.has(key);
  return h("button", { type: "button", class: on ? "spoiler on" : "spoiler", "data-spoil": key, "aria-pressed": String(on), title: on ? `${text} (click to hide)` : "Click to show" }, on ? text : "Hidden name");
}

function person(name) {
  if (name === "?") return "Not logged in";
  const display = displays.get(keyOf(name));
  return spoiler(name, display && display !== name ? `${display} (@${name})` : name);
}

const people = (all) => all.flatMap((name, i) => (i ? [", ", person(name)] : [person(name)]));
const veil = (text) => (pattern ? text.split(pattern).map((part, i) => (i % 2 ? spoiler(part) : part)) : [text]);

const LOOK = { "In Game": "good", Banned: "bad", "Needs Update": "bad", "No Internet": "bad", "Keeps failing": "bad", "Not started": "off", Stopped: "off", "Not running": "off", "No answer": "off" };
function mark(status) {
  const kind = LOOK[status] || "wait";
  const color = { good: "var(--good)", bad: "var(--bad)", wait: "var(--wait)", off: "var(--soft)" }[kind];
  const shape = { good: "M5 8.2l2.1 2.1L11 6", bad: "M5.7 5.7l4.6 4.6M10.3 5.7l-4.6 4.6", wait: "M8 4.8V8l2.2 1.4", off: "M5.5 8h5" }[status === "Paused" ? "" : kind] || "M6.5 5.6v4.8M9.5 5.6v4.8";
  return h("span", { class: `mark ${kind}` },
    h("svg", { viewBox: "0 0 16 16", fill: "none", stroke: color, "stroke-width": "1.6", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true" },
      h("circle", { cx: 8, cy: 8, r: 6.6 }), h("path", { d: shape })),
    status);
}

const btn = (text, job, u, more = {}) => h("button", { type: "button", "data-do": job, "data-key": job, "data-id": u && u.id, ...more }, text);

const mode = (u) => u.s.mode.replace(/^Following (.*?)( - .*seen \d+s ago)$/, "Follows $1").replace(/^.* is the main account, .*$/, "Main account").replace(/^Auto rejoin only$/, "");
const keyed = new Map();
const wantsKey = (u) => u.s.accounts.some((a) => a.key) && Date.now() - (keyed.get(u.id) || 0) > 60000;
const failing = (a) => a.fails >= 3 && !["In Game", "Banned", "Needs Update", "Paused"].includes(a.status);
const state = (a) => (failing(a) ? "Keeps failing" : a.status);

function doing(a, now) {
  if (a.status === "Rejoining" && a.next > now) return `Next try in ${brief(a.next - now)}`;
  if (a.status === "Joining") return `Loading for ${brief(now - a.since)}`;
  return { Rejoining: "About to join", Starting: "Getting ready", Paused: "Press Resume to continue", Waiting: "Waiting for the party leader", "Getting Key": "Finish the key page in its browser and copy the key", Banned: "Unbanned? Press Rejoin", "Needs Update": "Install the new Delta, then press Rejoin. Don't press Upgrade", "No Internet": "Waiting for the internet" }[a.status] || a.status;
}

function timeline(u, a, bare) {
  if (!a.track || !a.track.length) return null;
  const now = nowOf(u), from = now - 86400, parts = { o: [], p: [], g: [], w: [], b: [] }, sum = { g: 0 };
  let drops = 0;
  a.track.forEach(([at, kind], i) => {
    const start = Math.max(from, at), end = i + 1 < a.track.length ? a.track[i + 1][0] : now;
    if (end <= start || !parts[kind]) return;
    sum[kind] = (sum[kind] || 0) + end - start;
    if (kind === "w" && i && a.track[i - 1][1] === "g") drops++;
    parts[kind].push(h("rect", { x: ((start - from) / 60).toFixed(1), y: 0, width: Math.max(kind === "g" ? 0 : 5, (end - start) / 60).toFixed(1), height: 10, fill: { g: "var(--good)", w: "var(--wait)", b: "var(--bad)", p: "var(--hold)", o: "var(--off)" }[kind] }));
  });
  const all = Math.max(1, now - Math.max(from, a.track[0][0])), pct = Math.min(100, Math.round((100 * sum.g) / Math.max(1, all - (sum.p || 0))));
  const text = `Last ${all < 86000 ? span(all) : "24 hours"}: ${pct}% in game, ${plural(drops, "drop")}`;
  return h("div", { class: "track wide", title: `${bare ? `${text}. ` : ""}Green: in game. Yellow: rejoining. Blue-grey: paused. Grey: rejoiner off. Red: banned.` },
    h("svg", { viewBox: "0 0 1440 10", preserveAspectRatio: "none", role: "img", "aria-label": text }, Object.values(parts).flat()),
    !bare && h("div", {}, text));
}

function reasons(u) {
  const top = Object.entries(u.s.day.why || {}).sort((a, b) => b[1] - a[1]), more = top.slice(3).reduce((n, [, c]) => n + c, 0);
  return top.length ? `Rejoin reasons today: ${top.slice(0, 3).map(([text, n]) => `${text} (${n})`).join(", ")}${more ? `, other (${more})` : ""}` : "";
}

function why(u, a) {
  if (["In Game", "Paused", "Waiting"].includes(a.status)) return "";
  const last = u.s.history.filter(([, who]) => who === a.name).pop();
  return [a.fails > 1 ? `${a.fails} tries failed.` : "", last && nowOf(u) - last[0] < 86400 ? `Last reason: ${last[2].split(" · ")[0]}` : ""].filter(Boolean).join(" ");
}

const again = (u, a) => btn("Rejoin", "rejoin", u, { "data-pkg": a.pkg, "aria-label": "Rejoin this account", disabled: busy.has(u.id) || u.s.paused });

function account(u, a, many) {
  const now = nowOf(u), inGame = a.status === "In Game", facts = why(u, a);
  return h("div", { class: "acc", "data-key": a.pkg },
    many && h("div", { class: "name" }, person(a.name)),
    many && mark(state(a)),
    h("div", { class: inGame ? "big" : many ? "big text" : "big text wide" }, inGame ? clock(now - a.game_since) : doing(a, now)),
    many && again(u, a),
    facts && h("div", { class: "facts wide" }, veil(facts)),
    timeline(u, a));
}

function describe(u) {
  const off = busy.get(u.id), all = u.s.accounts, name = title(u);
  const m = { id: u.id, name, u, who: all.map((a) => a.name), tag: u.s.index >= 0 && name !== `MuMu ${u.s.index}` ? `MuMu ${u.s.index}` : "" };
  if (u.s.idle && isOpen(u) && !off) return { ...m, status: "Not started", text: "Press Start to begin.", start: true };
  if (isLive(u)) return { ...m, live: true, status: off || ["Banned", "Needs Update", "No Internet", "Keeps failing", "Getting Key", "Rejoining", "Joining", "Starting", "Paused", "Waiting"].find((x) => all.some((a) => state(a) === x)) || "In Game" };
  if (off) return { ...m, status: off, text: "This can take a minute or two." };
  if (!isStopped(u) && all.length && all.every((a) => a.status === "Banned")) return { ...m, status: "Banned", text: ["Every account here is banned from this game, so the rejoiner stopped.", ...all.map((a) => (u.s.history.filter(([, who, what]) => who === a.name && what.startsWith("Banned: ")).pop() || ["", "", ""])[2].split(" · ")[0])].filter(Boolean).join(" ") };
  return { ...m, status: isStopped(u) ? "Stopped" : "Not running", text: isStopped(u) ? "Press Start to run it again." : `Last seen ${span(nowOf(u) - u.s.updated)} ago.${u.s.index < 0 ? " Start it in Termux." : ""}`, start: u.s.index >= 0 };
}

function controls(m, tight) {
  const u = m.u, off = busy.has(m.id);
  if (!m.live) return m.start ? h("div", { class: "row" }, btn("Start", "start", m, { class: "main" })) : null;
  const stuck = m.status === "Keeps failing";
  const hold = u.s.paused ? btn("Resume", "resume", u, { disabled: off, "data-key": "hold", class: "main" }) : btn("Pause", "pause", u, { disabled: off, "data-key": "hold" });
  const redo = !u.s.paused && btn(u.s.accounts.length > 1 ? "Rejoin all" : "Rejoin", "rejoin", u, { disabled: off, class: stuck ? "main" : null });
  const extra = [
        u.s.index >= 0 && wantsKey(u) && btn("Enter Delta key", "key", u, { disabled: off, class: "main" }),
        u.s.index >= 0 && btn(shots.has(u.id) ? "Hide screen" : "Show screen", "shot", u),
  ];
  return h("div", { class: "row" },
    tight ? (u.s.paused ? hold : redo) : [redo, hold, extra],
    !tight && updater(u),
    h("details", { class: "menu", "data-key": "menu" }, h("summary", { class: "more", "aria-label": `More for ${m.name}` }, "More"),
      h("div", { class: "drop" },
        tight && [!u.s.paused && hold, extra],
        u.s.index >= 0 && u.s.settings && btn("Settings", "prefs", u, { disabled: off }),
        tight && updater(u),
        btn("Stop", "stop", u, { disabled: off, class: "danger" }))));
}

function updater(u) {
  return u.s.news === "restart" && btn("Restart to update", "restart", u, { disabled: busy.has(u.id), class: "main" });
}

function notes(u, full) {
  return [
      wantsKey(u) && h("div", { class: "facts" }, "Delta asks for its key. Scripts don't run until it has one."),
      reasons(u) && full && h("div", { class: "facts" }, veil(reasons(u))),
      !full && u.s.ram >= 90 && h("div", { class: "facts" }, `RAM is almost full (${Math.round(u.s.ram)}%). Roblox can crash.`),
  ];
}

const picture = (m) => shots.has(m.id) && (shots.get(m.id).url ? h("img", { class: "shot", src: shots.get(m.id).url, alt: `Screen of ${m.name}` }) : h("p", {}, "Getting the screen"));
const under = (m) => [m.tag, m.live && mode(m.u)].filter(Boolean).join(", ");
const body = (m) => (m.live ? m.u.s.accounts.map((a) => account(m.u, a, m.u.s.accounts.length > 1)) : h("p", {}, veil(m.text)));

function card(m) {
  const sub = under(m);
  return h("section", { class: LOOK[m.status] === "bad" ? "card wrong" : "card", "aria-label": m.name, "data-key": m.id },
    h("div", { class: "top" }, h("div", {}, h("h2", {}, btn(m.name, "open", m, { class: "link", title: m.name })),
      (m.who.length === 1 || !m.live) && h("div", { class: "name" }, people(m.who)), sub && h("div", { class: "facts" }, veil(sub))), mark(m.status)),
    body(m),
    m.live && notes(m.u),
    shots.has(m.id) && h("div", { class: "screen" }, picture(m)),
    controls(m));
}

function lines(m) {
  const live = m.live ? m.u.s.accounts : [null], many = live.length > 1;
  return live.map((a, i) => h("tr", { "data-key": `${m.id} ${a ? a.pkg : ""}` },
    h("td", {}, !i && btn(m.name, "open", m, { class: "link", title: m.name })),
    h("td", {}, h("div", { class: "name" }, a ? person(a.name) : people(m.who))),
    h("td", {}, mark(a && !busy.has(m.id) ? state(a) : m.status)),
    h("td", { class: a && a.status === "In Game" ? "time" : "soft" }, a ? (a.status === "In Game" ? clock(nowOf(m.u) - a.game_since) : [doing(a, nowOf(m.u)), why(m.u, a) && ". ", veil(why(m.u, a))]) : veil(m.text)),
    h("td", { class: "day" }, a && timeline(m.u, a, true)),
    h("td", {}, many && i ? h("div", { class: "row" }, again(m.u, a)) : controls(m, true))));
}

const table = (heads, rows, kind) => h("div", { class: "panel" }, h("table", { class: kind }, h("thead", {}, h("tr", {}, heads.map((x) => h("th", {}, x)))), h("tbody", {}, rows)));
const arrow = (d) => h("svg", { viewBox: "0 0 16 16", fill: "none", stroke: "currentColor", "stroke-width": "1.8", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true" }, h("path", { d }));

function current(all) {
  const m = all.find((x) => x.id === chosen) || all.find((x) => LOOK[x.status] === "bad") || all[0];
  chosen = m.id;
  return m;
}

function single(all) {
  const m = current(all), u = m.u, sub = under(m);
  return h("div", {},
    all.length > 1 && h("div", { class: "bar" },
      btn(arrow("M10 3L5 8l5 5"), "step", null, { class: "step", "data-key": "back", "data-id": -1, "aria-label": "Previous instance", title: "Left arrow key" }),
      h("div", { class: "picks" }, all.map((x) => btn([mark(x.status).firstChild, h("span", {}, x.name)], "choose", x, { "data-key": x.id, "aria-pressed": String(x === m), title: x.status }))),
      btn(arrow("M6 3l5 5-5 5"), "step", null, { class: "step", "data-key": "next", "data-id": 1, "aria-label": "Next instance", title: "Right arrow key" })),
    h("div", { class: "one", "data-key": `one ${m.id}` },
      h("section", { class: "panel", "aria-label": m.name },
        h("div", { class: "top" }, h("div", {}, h("h2", {}, m.name), (m.who.length === 1 || !m.live) && h("div", { class: "name" }, people(m.who)), sub && h("div", { class: "facts" }, veil(sub))), mark(m.status)),
        body(m),
        m.live && notes(u, true),
        m.live && h("dl", { class: "stats" }, [["Uptime", clock(nowOf(u) - u.s.up)], ["CPU", `${Math.round(u.s.cpu)}%`], ["RAM", `${Math.round(u.s.ram)}%`, u.s.ram >= 90]].map(([label, value, full]) => h("div", { class: full && "full", title: full && "Almost full. Roblox can crash." }, h("dt", {}, label), h("dd", {}, value)))),
        controls(m)),
      m.live && h("section", { class: "panel", "aria-label": "Screen and log" },
        shots.has(m.id) && h("div", { class: "screen" }, picture(m)),
        h("h2", {}, "Log"), logText(u))));
}

function silent() {
  const groups = new Map();
  for (const { age, text } of seen) {
    const m = /^(\w{1,20}) \d+ \d+ (-?\d+) [01]/.exec(text);
    if (!m || units.has(m[2]) || (m[2] < 0 && units.has(m[1])) || age > 604800) continue;
    const key = m[2] < 0 ? m[1] : `MuMu ${m[2]}`, g = groups.get(key) || { name: m[2] < 0 ? "Another device" : key, who: [], age, id: m[2] < 0 ? m[1] : m[2] };
    g.who.push(m[1]); g.age = Math.min(g.age, age); groups.set(key, g);
  }
  return [...groups].sort().map(([, g]) => {
    const off = busy.get(g.id), mumu = /^\d+$/.test(g.id);
    if (off) return { ...g, status: off, text: "This can take a minute or two." };
    if (g.age < 120) return { ...g, status: "No answer", text: "It was just stopped, or its rejoiner is too old for this page. If it's still running, type looni in its Termux, pick Update, then stop and start it." };
    return { ...g, status: "Not running", text: `Last seen ${span(g.age)} ago. ${mumu ? "" : "Start it in Termux."}`.trim(), start: mumu };
  });
}

const startable = () => [...list().map(describe), ...(Date.now() - born < 12000 ? [] : silent())].filter((m) => m.start && !busy.has(m.id));

function needs(all, quiet) {
  const groups = new Map(), put = (text, name) => groups.set(text, [...(groups.get(text) || []), name]);
  for (const u of all) {
    if (busy.has(u.id)) continue;
    const has = (f) => u.s.accounts.some(f), name = title(u);
    if (u.s.idle && isOpen(u)) put("not started yet", name);
    else if (!isLive(u)) put("not running", name);
    else if (has((a) => a.status === "Banned")) put("a banned account", name);
    else if (has((a) => a.status === "No Internet")) put("no internet", name);
    else if (has(failing)) put("failing to join", name);
    else if (u.s.paused) put("paused", name);
    else if (has((a) => a.status === "Waiting")) put("waiting for the party leader", name);
    else if (has((a) => a.status !== "In Game")) put("joining", name);
  }
  for (const name of quiet) put("not running", name);
  const order = ["a banned account", "failing to join", "no internet", "not running", "not started yet", "paused", "waiting for the party leader", "joining"];
  return order.filter((x) => groups.has(x)).map((x) => { const g = groups.get(x); const verb = /^(a|no) /.test(x) ? ["has", "have"] : ["is", "are"]; return `${g.length > 3 ? `${g.length} instances` : g.join(", ").replace(/, ([^,]+)$/, " and $1")} ${verb[+(g.length > 1)]} ${x}.`; }).join(" ") || "Everything is in game.";
}

const keep = (name, value) => { try { value === undefined || localStorage.setItem(name, value); return localStorage.getItem(name); } catch { return value; } };
const dusk = matchMedia("(prefers-color-scheme: dark)");
let page = "instances", view = ["grid", "list", "one"].includes(keep("view")) ? keep("view") : "", chosen = "", theme = keep("theme") || "";
const isDark = () => (theme || (dusk.matches ? "dark" : "light")) === "dark";
if (theme) document.documentElement.dataset.theme = theme;

const empty = (head, text) => h("div", { class: "empty", "data-key": "empty" }, h("h2", {}, head), h("p", {}, text));
const toggle = (text, job, on) => btn([text, h("span", { class: "knob" })], job, null, { role: "switch", "aria-checked": String(!!on) });
const ICON = { instances: "M2 2h5v5H2zM9 2h5v5H9zM2 9h5v5H2zM9 9h5v5H9z", rejoins: "M13.5 8A5.5 5.5 0 1 1 11.6 3.8M12 1.5v3H9", logs: "M3 2h10v12H3zM5.5 5.5h5M5.5 8h5M5.5 10.5h3", party: "M8 7a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5zM3 14c0-3 2-4.5 5-4.5s5 1.5 5 4.5" };

function instances(all) {
  const how = view || (all.length > 4 ? "list" : "grid");
  if (how === "one") return h("div", { "data-key": "one" }, single(all));
  return how === "list" ? h("div", { "data-key": "list" }, table(["Instance", "Account", "Status", "Time in game", "Last 24 hours", ""], all.flatMap(lines), "list"))
    : h("div", { class: "cards", "data-key": "grid" }, all.map(card));
}

function rejoins(all) {
  const past = all.flatMap((u) => u.s.history.map(([at, who, what]) => [at, who, what, title(u)])).sort((a, b) => b[0] - a[0]).slice(0, 60);
  if (!past.length) return empty("No rejoins yet", "Every kick, crash or freeze shows up here with its reason.");
  const today = new Date().toDateString(), clockAt = (d) => `${two(d.getHours())}:${two(d.getMinutes())}`;
  const when = (at) => { const d = new Date(at * 1000); return d.toDateString() === today ? clockAt(d) : `${d.toLocaleDateString(undefined, { month: "short", day: "numeric" })}, ${clockAt(d)}`; };
  const played = (what) => /^(.*?) · connected for (.+)$/.exec(what) || [what, what, ""];
  return h("div", { "data-key": "rejoins" }, table(["Time", "Instance", "Account", "Reason", "Played before"], past.map(([at, who, what, from]) => h("tr", {}, h("td", { class: "time soft" }, when(at)), h("td", {}, from), h("td", {}, person(who)), h("td", {}, veil(played(what)[1])), h("td", { class: "time" }, played(what)[2])))));
}

const logText = (u) => h("pre", { tabindex: "0", "aria-label": `Log of ${title(u)}` }, u.s.log.length ? veil(u.s.log.join("\n")) : "Empty");

function logs(all) {
  const some = all.filter((m) => m.u);
  if (!some.length) return empty("No logs yet", "Every running instance shows its log here.");
  return h("div", { class: "cards logs", "data-key": "logs" }, some.map((m) => h("section", { class: "panel", "aria-label": m.name, "data-key": m.id },
    h("div", { class: "top" }, h("h2", {}, btn(m.name, "open", m, { class: "link", title: m.name })), mark(m.status)), logText(m.u))));
}

function together(all, live) {
  const party = live.find((u) => u.s.party && !u.s.party.ended);
  if (!party) return empty("No party running", "Make or join one in Termux with option 2, Party.");
  const mine = new Set(all.flatMap((u) => u.s.accounts.map((a) => a.name.toLowerCase())));
  const mates = party.s.party.mates.filter(([, name]) => !mine.has(name.replace(/^.*\((\w+)\)$/, "$1").toLowerCase()));
  if (!mates.length) return empty("Only you so far", "Friends show up here when they join with your code.");
  return h("div", { "data-key": "party" }, table(["Player", "Status"], mates.map(([rank, name, text, lead]) => h("tr", {}, h("td", {}, spoiler(name), lead && " Leader"), h("td", {}, h("span", { class: "mark", style: "white-space:normal" }, mark(["Not running", "Rejoining", "In Game"][rank]).firstChild, text))))));
}

function draw() {
  learn();
  const all = list(), live = lively(), newer = all.filter((u) => isOpen(u) && u.s.news === "update"), near = all.filter((u) => isOpen(u) || u.age < 86400), inGame = live.flatMap((u) => u.s.accounts).filter((a) => a.status === "In Game").length;
  const early = Date.now() - born < 12000, away = early ? [] : silent(), gone = away.filter((g) => g.age < 86400), every = [...all.map(describe), ...away];
  const count = near.reduce((n, u) => n + u.s.accounts.length, 0) + gone.reduce((n, g) => n + g.who.length, 0), idleAll = lost || !live.length, paused = live.length && live.every((u) => u.s.paused);
  const home = page === "instances", party = live.find((u) => u.s.party && !u.s.party.ended);
  const head = lost ? "Dashboard is closed" : !home ? { rejoins: "Recent rejoins", logs: "Logs", party: party && party.s.party.locked ? "Party (locked)" : "Party" }[page] : count ? `${inGame} of ${count} in game` : early ? "Looking for your instances" : every.length ? "No instance is answering" : "Nothing running";
  const text = lost ? "Open the dashboard file again. Rejoining keeps going without it." : home && count ? `${needs(near, gone.map((g) => g.name))}${newer.length ? " Update available: type looni in Termux." : ""}` : "";
  document.title = count && !lost ? `${inGame}/${count} Roblox Rejoiner` : "Roblox Rejoiner";
  const link = (id, name) => btn([h("svg", { viewBox: "0 0 16 16", fill: "none", stroke: "currentColor", "stroke-width": "1.4", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true" }, h("path", { d: ICON[id] })), name], "page", { id }, { "data-key": id, "aria-current": page === id ? "page" : null });
  const how = view || (every.length > 4 ? "list" : "grid");
  const reading = [...document.querySelectorAll("pre")].filter((x) => x.scrollTop + x.clientHeight < x.scrollHeight - 8);
  morph($("app"), h("div", { id: "app" },
    h("aside", {}, h("div", { class: "brand" }, "Roblox Rejoiner"),
      h("nav", { "aria-label": "Pages" }, link("instances", "Instances"), link("rejoins", "Recent rejoins"), link("logs", "Logs"), link("party", "Party")),
      h("div", { class: "switches" }, toggle("Show names", "names", shown.size), "Notification" in window && toggle("Alerts", "alerts", alerts), toggle("Dark mode", "theme", isDark()))),
    h("main", {},
      h("div", { class: "head" },
        h("div", {}, h("h1", {}, head), text && h("p", {}, text)),
        home && !lost && every.length > 0 && h("div", { class: "row" },
          btn("Start all", "all-start", null, { disabled: !startable().length, class: startable().length ? "main" : null }),
          !idleAll && !paused && live.length > 1 && btn("Rejoin all", "all-rejoin"),
          !idleAll && live.length > 1 && (paused ? btn("Resume all", "all-resume") : btn("Pause all", "all-pause")),
          h("div", { class: "views", role: "group", "aria-label": "View" }, [["grid", "Grid"], ["list", "List"], ["one", "One at a time"]].map(([id, name]) => btn(name, "view", { id }, { "data-key": id, "aria-pressed": String(how === id) }))))),
      lost ? null : page === "rejoins" ? rejoins(all) : page === "logs" ? logs(every) : page === "party" ? together(all, live) : every.length ? instances(every)
        : early ? empty("One moment", "Running instances show up within a few seconds.") : found ? empty("Nothing found yet", "In MuMu, open Termux and type rejoin. It shows up here by itself.") : empty("Can't find MuMu's shared folder", "Start the rejoiner once in MuMu, then come back here.")),
    h("div", { id: "say", role: "status" }, said[0] && h("div", {}, h("span", {}, said[0]), said[1] && btn("Close", "hush")))));
  for (const x of document.querySelectorAll("pre")) if (!reading.includes(x)) x.scrollTop = x.scrollHeight;
}

let build = "";
let alerts = false;
try { alerts = localStorage.getItem("alerts") === "on" && Notification.permission === "granted"; } catch {}

function notify(id, name, text) {
  const key = `${id} ${text}`, now = Date.now();
  if (!alerts || now - (told.get(key) || 0) < 1800000) return;
  told.set(key, now);
  try { new Notification(name, { body: text, tag: key }); } catch {}
}

function watchdog() {
  const now = Date.now();
  for (const u of units.values()) {
    const w = ward.get(u.id) || { gone: 0, sent: false };
    const flags = u.s.accounts.map((a) => (a.status === "Banned" ? "An account got banned from the game." : a.fails >= 3 && a.status !== "In Game" ? "An account can't stay in game." : ""));
    if (w.flags) flags.forEach((text, i) => text && text !== w.flags[i] && notify(u.id, title(u), text));
    Object.assign(w, { flags, name: title(u), off: isStopped(u) || u.s.idle || busy.has(u.id) || u.s.accounts.every((a) => ["Banned", "Needs Update"].includes(a.status)) });
    ward.set(u.id, w);
  }
  for (const [id, w] of ward) {
    if (w.off || isLive(units.get(id))) Object.assign(w, { gone: 0, sent: false, live: w.live || !w.off });
    else if (!w.live) continue;
    else if (!w.gone) w.gone = now;
    else if (!w.sent && now - w.gone > 25000) { w.sent = true; notify(id, w.name, "It stopped answering."); }
  }
}

async function toggleAlerts() {
  if (!alerts && (await Notification.requestPermission()) !== "granted") return say("Your browser blocks notifications for this page. Allow them in the address bar, then try again.", true);
  alerts = !alerts;
  try { localStorage.setItem("alerts", alerts ? "on" : "off"); } catch {}
  say(alerts ? "You get a notification when an account is banned or keeps failing, or an instance stops answering. Keep this page open." : "Alerts are off.");
}

async function ask(path, body, secs = 30) {
  try {
    const res = await fetch(path, { method: "POST", headers: { "X-Looni": "1" }, body: JSON.stringify(body), signal: AbortSignal.timeout(secs * 1000) });
    return { ok: res.ok, text: await res.text() };
  } catch { return { ok: false, text: "The dashboard didn't answer" }; }
}

async function shoot(id) {
  const shot = shots.get(id);
  if (!shot || shot.busy) return;
  shot.busy = true;
  try {
    const res = await fetch(`/api/shot?to=${id}`, { headers: { "X-Looni": "1" }, signal: AbortSignal.timeout(30000) });
    if (!res.ok) throw new Error(await res.text());
    const url = URL.createObjectURL(await res.blob()), old = shot.url;
    if (shots.get(id) !== shot) return URL.revokeObjectURL(url);
    shot.url = url; draw();
    if (old) URL.revokeObjectURL(old);
  } catch (e) {
    if (shots.get(id) === shot) { closeShot(id); say(`${units.has(id) ? title(units.get(id)) : id}: ${e.message}.`, true); }
  } finally { shot.busy = false; shot.at = Date.now(); }
}

function closeShot(id) {
  const shot = shots.get(id);
  shots.delete(id);
  if (shot && shot.url) URL.revokeObjectURL(shot.url);
  draw();
}

async function giveKey(u) {
  const box = $("keybox"), field = $("deltakey");
  $("keyhead").textContent = `${title(u)} needs a key`;
  field.value = ""; box.returnValue = "no"; box.showModal();
  await closed(box);
  const key = field.value.trim();
  field.value = "";
  if (box.returnValue !== "yes" || !key) return;
  busy.set(u.id, "Entering the key"); draw();
  const r = await ask("/api/key", { to: u.id, key }, 120);
  if (r.ok) keyed.set(u.id, Date.now());
  busy.delete(u.id);
  say(r.ok ? `${title(u)}: Delta took the key.` : `${title(u)}: ${r.text}.`, !r.ok);
}

async function options(u) {
  const now = u.s.settings, live = lively().filter((x) => x.s.settings && x.s.index >= 0), box = $("prefs");
  $("prefshead").textContent = `${title(u)} settings`;
  $("pfreeze").checked = now.freeze_check; $("psummary").disabled = now.hook === false; $("psummary").checked = now.summary && now.hook !== false; $("phours").value = now.restart_hours;
  $("plink").value = ""; $("pall").checked = false; $("pallrow").hidden = live.length < 2; $("pallrow").style.display = live.length < 2 ? "none" : "";
  $("plinkhint").textContent = now.party ? "Your party's link is used instead of this one." : now.many ? "Replaces the separate link of every account on it." : "";
  box.returnValue = "no"; box.showModal();
  await closed(box);
  const set = { freeze_check: $("pfreeze").checked, ...(now.hook === false ? {} : { summary: $("psummary").checked }), restart_hours: Number($("phours").value) }, link = $("plink").value.trim();
  $("plink").value = "";
  if (box.returnValue !== "yes") return;
  if (link) set.link = link;
  const bad = [], all = $("pall").checked ? live : [u];
  for (const x of all) {
    busy.set(x.id, "Saving"); draw();
    const r = await ask("/api/set", { to: x.id, set: JSON.stringify(set) });
    busy.delete(x.id);
    if (!r.ok) bad.push(`${title(x)}: ${r.text}.`);
  }
  say(bad.length ? bad.join(" ") : `Saved on ${plural(all.length, "instance")}. Link and scheduled restart are used from the next rejoin.`, bad.length);
}

let hush;
const say = (text, bad) => { said = [text, !!bad]; clearTimeout(hush); if (!bad) hush = setTimeout(() => say(""), 20000); draw(); };
const nap = (ms) => new Promise((r) => setTimeout(r, ms));

async function poll() {
  try {
    const got = await (await fetch("/api/state", { headers: { "X-Looni": "1" }, signal: AbortSignal.timeout(8000) })).json();
    const at = Date.now(), ids = new Set();
    if (at - reached > 15000) born = at;
    build = build || got.build;
    if (got.build !== build && !busy.size && !document.querySelector("dialog[open]")) return location.reload();
    found = got.found; seen = got.seen; lost = false; reached = at;
    for (const { id, age, text } of got.live) {
      ids.add(id);
      try { const s = JSON.parse(text); const u = { id, age, at, s }; card(describe(u)); s.history.forEach(([a, b, c]) => a + b + c); if (s.party) s.party.mates.forEach(([a, b]) => b.trim()); units.set(id, u); } catch {}
    }
    watchdog();
    for (const id of shots.keys()) if (!isLive(units.get(id)) && !busy.has(id)) closeShot(id);
    for (const [id, u] of units) if (!ids.has(id) && Date.now() - u.at > 60000) units.delete(id);
    for (const [id, w] of waits) { const u = units.get(w.to); if (u && u.s.did.id === id) { waits.delete(id); w.done(u.s.did); } }
  } catch { if (Date.now() - reached > (busy.size || [...shots.values()].some((s) => s.busy) ? 40000 : 9000)) lost = true; }
  draw();
}

async function send(id, job, pkg, secs = 25) {
  const u = units.get(id), nonce = [...crypto.getRandomValues(new Uint8Array(6))].map((b) => b.toString(16).padStart(2, "0")).join("");
  busy.set(id, { pause: "Pausing", resume: "Resuming", rejoin: "Rejoining", restart: "Restarting", stop: "Stopping", start: "Starting" }[job]); draw();
  try {
    const answer = new Promise((done) => waits.set(nonce, { to: id, done }));
    const res = await fetch("/api/do", { method: "POST", headers: { "X-Looni": "1" }, body: JSON.stringify({ to: id, id: nonce, do: job, pkg: pkg || "" }) });
    if (!res.ok) throw 0;
    return await Promise.race([answer, nap(secs * 1000).then(() => ({ ok: false, text: "no answer. Check that it's open in MuMu, then try again" }))]);
  } catch { return { ok: false, text: "couldn't be reached" }; } finally { waits.delete(nonce); busy.delete(id); draw(); }
}

$("keycancel").onclick = () => $("keybox").close("no");
$("pcancel").onclick = () => $("prefs").close("no");
const closed = (box) => new Promise((r) => { box.onclose = () => box.open || r(); });

function sure(head, text, yes) {
  $("boxhead").textContent = head; $("boxtext").textContent = text; $("boxyes").textContent = yes;
  const box = $("box"); box.returnValue = "no"; box.showModal();
  return closed(box).then(() => box.returnValue === "yes");
}

async function start(id) {
  const u = units.get(id), name = u ? title(u) : `MuMu ${id}`, idle = u && u.s.idle && isOpen(u);
  const now = (text) => { busy.set(id, text); draw(); };
  let r, fresh = false;
  now("Starting");
  try {
    if (idle) r = await send(id, "start");
    else {
      const until = Date.now() + 480000;
      for (r = await ask("/api/open", { to: id, first: true }); r.ok && r.text === "wait"; r = await ask("/api/open", { to: id })) {
        fresh = true;
        now("Opening MuMu");
        if (Date.now() > until) return `${name}: MuMu didn't finish opening after 8 minutes.`;
        await nap(8000);
      }
      now("Starting");
      for (const end = Date.now() + 90000; r.ok; await nap(8000)) {
        r = await ask("/api/start", { to: id });
        if (r.ok || r.text === "It's already running") { r.ok = true; break; }
        if (!fresh || Date.now() > end) break;
        r.ok = true;
      }
      if (r.text !== "ok" && r.text !== "It's already running") r.ok = false;
    }
    if (r.ok) for (const end = Date.now() + 60000; !isLive(units.get(id)) && Date.now() < end; await nap(500)) now("Starting");
  } finally { busy.delete(id); draw(); }
  return !r.ok ? `${name}: ${r.text}.` : isLive(units.get(id)) ? "" : `${name} didn't start. Open Termux there to see why.`;
}

const shut = (but) => document.querySelectorAll("details.menu[open]").forEach((d) => d !== but && d.removeAttribute("open"));
const chooseView = (to) => { view = to; keep("view", to); };
function step(by) {
  const all = [...list().map((u) => u.id), ...(Date.now() - born < 12000 ? [] : silent().map((g) => g.id))];
  if (all.length) chosen = all[(all.indexOf(chosen) + by + all.length) % all.length];
  draw();
}

document.addEventListener("keydown", (e) => {
  if (e.key === "Escape") {
    const open = document.querySelector("details.menu[open]");
    if (open) { shut(); open.firstChild.focus(); }
  }
  const by = { ArrowLeft: -1, ArrowRight: 1 }[e.key];
  if (!by || page !== "instances" || view !== "one" || e.altKey || e.ctrlKey || e.metaKey || e.shiftKey || e.target.closest("input, pre, dialog, details") || document.querySelector("dialog[open]")) return;
  e.preventDefault();
  step(by);
});
dusk.addEventListener("change", () => draw());

document.addEventListener("click", async (e) => {
  shut(e.target.closest("summary") && e.target.closest("details"));
  const hidden = e.target.closest("button[data-spoil]");
  if (hidden) { const key = hidden.dataset.spoil; shown.delete(key) || shown.add(key); return draw(); }
  const b = e.target.closest("button[data-do]");
  if (!b || b.disabled) return;
  const { do: job, id, pkg } = b.dataset, u = units.get(id);
  if (job === "page") { page = id; scrollTo(0, 0); return draw(); }
  if (job === "view") { chooseView(id); return draw(); }
  if (job === "open") { chosen = id; page = "instances"; chooseView("one"); scrollTo(0, 0); return draw(); }
  if (job === "choose") { chosen = id; return draw(); }
  if (job === "step") return step(Number(id));
  if (job === "theme") { theme = isDark() ? "light" : "dark"; document.documentElement.dataset.theme = theme; keep("theme", theme); return draw(); }
  if (job === "hush") return say("");
  if (job === "names") { const every = [...names.values()], on = shown.size; shown.clear(); if (!on) every.forEach((n) => shown.add(n)); return draw(); }
  if (job === "alerts") return toggleAlerts();
  if (job === "prefs") return options(u);
  if (job === "key") return giveKey(u);
  if (job === "shot") { if (shots.has(id)) return closeShot(id); if (b.closest(".list")) { chosen = id; chooseView("one"); } shots.set(id, { url: "", at: 0, busy: false }); draw(); return shoot(id); }
  if (job === "start") {
    const bad = await start(id);
    return say(bad || `${units.has(id) ? title(units.get(id)) : `MuMu ${id}`} is running.`, !!bad);
  }
  const full = u && title(u) + (u.s.index >= 0 && title(u) !== `MuMu ${u.s.index}` ? ` (MuMu ${u.s.index})` : "");
  if (job === "all-start") {
    const all = startable(), shutDown = all.filter((m) => m.status === "Not running");
    if (shutDown.length && !(await sure("Start all?", `This opens ${shutDown.map((m) => m.name).join(", ")} in MuMu and starts the rejoiner. It can take a few minutes.`, "Start all"))) return;
    all.forEach((m) => busy.set(m.id, "Starting"));
    const bad = (await Promise.all(all.map(async (m) => { await nap(15000 * Math.max(0, shutDown.indexOf(m))); return start(m.id); }))).filter(Boolean);
    say(bad.join(" ") || `Started ${plural(all.length, "instance")}.`, bad.length > 0);
  } else if (job.startsWith("all-")) {
    const act = job.slice(4), ids = lively().filter((x) => !busy.has(x.id)).filter((x) => act === "rejoin" ? !x.s.paused : x.s.paused === (act === "resume")).map((x) => x.id);
    if (act === "rejoin" && !(await sure(`Rejoin on ${plural(ids.length, "instance")}?`, "This restarts Roblox on all of them.", "Rejoin all"))) return;
    const got = await Promise.all(ids.map((x) => send(x, act))), bad = ids.filter((_, i) => !got[i].ok);
    say(bad.length ? `No answer from ${bad.map((x) => title(units.get(x))).join(", ")}.` : `${{ pause: "Paused", resume: "Resumed", rejoin: "Rejoining" }[act]} ${plural(ids.length, "instance")}.`, bad.length);
  } else {
    if (job === "restart" && !(await sure(`Restart ${full}?`, "This restarts Roblox too.", "Restart"))) return;
    if (job === "stop" && !(await sure(`Stop ${full}?`, "It stops rejoining until you press Start. To take a break, use Pause.", "Stop"))) return;
    const name = title(u), r = await send(id, job, pkg);
    say(`${name}: ${r.text}.`, !r.ok);
  }
});

(async () => { for (;;) { await poll(); await nap(2000); } })();
setInterval(draw, 1000);
setInterval(() => { if (!document.hidden) for (const [id, s] of shots) if (Date.now() - s.at > 10000) shoot(id); }, 1000);
document.addEventListener("visibilitychange", () => document.hidden || poll());
</script>
</body>
</html>
'@
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Host.UI.RawUI.WindowTitle = 'Roblox Rejoiner Dashboard'
$jobs = 'pause', 'resume', 'rejoin', 'restart', 'stop', 'start'

$source = 'https://github.com/looni-1/looni-rejoiner/releases/latest/download/dashboard.bat'

function Get-Update {
    $script:checked = [DateTime]::UtcNow
    try {
        Add-Type -AssemblyName System.Net.Http
        $web = New-Object Net.Http.HttpClient
        $web.Timeout = [TimeSpan]::FromSeconds(5)
        try { $new = [Text.Encoding]::UTF8.GetString($web.GetByteArrayAsync($source).Result) } finally { $web.Dispose() }
        if ($new -ceq [IO.File]::ReadAllText($env:LOONI_BAT) -or -not $new.StartsWith('@set "LOONI_BAT=') -or -not $new.TrimEnd().EndsWith("'looni-end'")) { return }
        $code = ($new -split [char]10, 2)[1]
        [void][ScriptBlock]::Create($code)
        [IO.File]::WriteAllText("$env:LOONI_BAT.new", $new)
        [IO.File]::Replace("$env:LOONI_BAT.new", $env:LOONI_BAT, [NullString]::Value)
        Write-Host "`n  Updated the dashboard to the newest version." -ForegroundColor Green
        $code
    } catch { }
}

function Get-Apps {
    $keys = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    try { Get-ItemProperty $keys -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like 'MuMu*' -and $_.InstallLocation } } catch { }
}

function Get-Spots {
    $spots = @([IO.Path]::Combine([Environment]::GetFolderPath('MyDocuments'), 'MuMuSharedFolder'))
    foreach ($app in Get-Apps) {
        try {
            foreach ($vm in Get-ChildItem ([IO.Path]::Combine($app.InstallLocation.Trim('"'), 'vms\*\*.nemu')) -ErrorAction SilentlyContinue) {
                $found = [regex]::Match((Read-Text $vm.FullName), 'name="MuMuShared" hostPath="([^"]+)"')
                if ($found.Success) { $spots += [Net.WebUtility]::HtmlDecode($found.Groups[1].Value) }
            }
        } catch { }
    }
    $spots | Select-Object -Unique
}

function Find-Shared {
    if ($env:LOONI_FOLDER) { return $env:LOONI_FOLDER }
    if (-not $script:spots) { $script:spots = Get-Spots }
    $names = 'looniRejoiner', 'rejoiner'
    $best = $script:spots | ForEach-Object { foreach ($name in $names) { [IO.Path]::Combine($_, 'Download', $name) } } | Where-Object { [IO.Directory]::Exists($_) } |
        Sort-Object { (Get-ChildItem -LiteralPath $_ -Force -File | Where-Object Name -ne '.web' | Measure-Object LastWriteTimeUtc -Maximum).Maximum } -Descending | Select-Object -First 1
    if ($best) { foreach ($name in $names) { [IO.Path]::Combine([IO.Path]::GetDirectoryName($best), $name) } }
}

function Get-Folders { $script:shared | Where-Object { $_ -and [IO.Directory]::Exists($_) } }

function Read-Text($path) {
    $file = [IO.File]::Open($path, 'Open', 'Read', 'ReadWrite, Delete')
    try { (New-Object IO.StreamReader($file)).ReadToEnd() } finally { $file.Dispose() }
}

function Send-Beat {
    $now = [DateTime]::UtcNow
    if (-not $script:shared -or ($now - $script:beat).TotalSeconds -le 4) { return }
    foreach ($folder in Get-Folders) { try { [IO.File]::WriteAllText((Join-Path $folder '.web'), [string]$now.Ticks) } catch { } }
    $script:beat = $now
}

function Get-State {
    $now = $script:asked = [DateTime]::UtcNow
    if (-not (Get-Folders) -or (-not $script:any -and ($now - $script:looked).TotalSeconds -gt 4)) {
        $script:shared = Find-Shared
        $script:looked = $now
    }
    $live = @()
    $seen = @()
    $known = @{}
    $folders = @(Get-Folders)
    if ($folders) {
        Send-Beat
        foreach ($file in Get-ChildItem -LiteralPath $folders -Force -File | Sort-Object LastWriteTimeUtc -Descending) {
            try {
                $age = [Math]::Max(0, ($now - $file.LastWriteTimeUtc).TotalSeconds)
                if ($file.Name -like '.do-*' -and $age -gt 30) { $file.Delete(); continue }
                if ($age -gt 604800 -or $known[$file.Name]) { continue }
                $known[$file.Name] = $true
                if ($file.Name -match '^\.web-([\w-]{1,20})$' -and $file.Length -lt 300KB -and $live.Count -lt 50) {
                    $live += @{ id = $Matches[1]; age = $age; text = Read-Text $file.FullName }
                } elseif ($file.Name -match '^\w{1,20}$' -and $file.Length -lt 60 -and $seen.Count -lt 200) {
                    $seen += @{ age = $age; text = "$($file.Name) $(Read-Text $file.FullName)" }
                }
            } catch { }
        }
    }
    $script:any = @($live | Where-Object { $_.age -lt 60 }).Count -gt 0
    ConvertTo-Json -Compress -InputObject @{ found = [bool]$folders; live = $live; seen = $seen; build = $build }
}

function Send-Order($body) {
    $ask = $body | ConvertFrom-Json
    if ("$($ask.to)" -notmatch '^[\w-]{1,20}$' -or "$($ask.id)" -notmatch '^[a-z0-9]{6,20}$' -or $jobs -cnotcontains "$($ask.do)" -or "$($ask.pkg)" -notmatch '^[\w.]{0,100}$') { return $false }
    $folder = Get-Folders | Sort-Object { [IO.File]::GetLastWriteTimeUtc((Join-Path $_ ".web-$($ask.to)")) } -Descending | Select-Object -First 1
    if (-not $folder) { return $false }
    $order = @{ id = "$($ask.id)"; at = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); do = "$($ask.do)" }
    if ($ask.pkg) { $order.pkg = "$($ask.pkg)" }
    $draft = Join-Path $folder ".tmp-$($ask.id)"
    [IO.File]::WriteAllText($draft, (ConvertTo-Json -Compress -InputObject $order))
    [IO.File]::Move($draft, (Join-Path $folder ".do-$($ask.to)-$($ask.id)"))
    $true
}

function Invoke-Tool($exe, $line, $secs = 7) {
    $info = New-Object Diagnostics.ProcessStartInfo $exe, $line
    $info.UseShellExecute = $false
    $info.CreateNoWindow = $true
    $info.RedirectStandardInput = $true
    $info.RedirectStandardOutput = $true
    $tool = [Diagnostics.Process]::Start($info)
    try {
        $tool.StandardInput.Close()
        $data = New-Object IO.MemoryStream
        $copy = $tool.StandardOutput.BaseStream.CopyToAsync($data)
        $until = [DateTime]::UtcNow.AddSeconds($secs)
        while (-not $copy.Wait(500)) {
            Send-Beat
            if ([DateTime]::UtcNow -gt $until) { throw "MuMu didn't answer in time" }
        }
        , $data.ToArray()
    } finally {
        if (-not $tool.HasExited) { try { $tool.Kill() } catch { } }
        $tool.Dispose()
    }
}

function Get-Phone($index) {
    if ("$index" -notmatch '^\d{1,4}$') { throw 'That only works for MuMu instances' }
    if (-not $script:manager) {
        $folder = foreach ($app in Get-Apps) { foreach ($sub in 'nx_main', 'shell') { [IO.Path]::Combine($app.InstallLocation.Trim('"'), $sub) } }
        $folder = $folder | Where-Object { [IO.File]::Exists("$_\adb.exe") -and [IO.File]::Exists("$_\MuMuManager.exe") } | Select-Object -First 1
        if (-not $folder) { throw "Can't find MuMu on this PC" }
        $script:manager = "$folder\MuMuManager.exe"
    }
    [Text.Encoding]::UTF8.GetString((Invoke-Tool $script:manager "info -v $index")) | ConvertFrom-Json
}

function Open-Phone($index, $first) {
    $about = Get-Phone $index
    if ($about.errcode) { throw "MuMu $index isn't in MuMu anymore" }
    if ($about.is_android_started) { return 'ok' }
    if ($first -and -not $about.is_process_started) {
        $said = try { [Text.Encoding]::UTF8.GetString((Invoke-Tool $script:manager "control -v $index launch" 20)) } catch { '' }
        if ($said -match '"errcode":\s*-') { throw "MuMu couldn't open MuMu $index" }
    }
    'wait'
}

function Connect-Phone($index) {
    $about = Get-Phone $index
    if (-not $script:adb) {
        $folder = [IO.Path]::GetDirectoryName($script:manager)
        $info = New-Object Diagnostics.ProcessStartInfo "$folder\adb.exe", "-P $adbPort start-server"
        $info.WindowStyle = 'Hidden'
        [void][Diagnostics.Process]::Start($info).WaitForExit(7000)
        $script:adb = "$folder\adb.exe"
    }
    if (-not $about.is_android_started -or -not $about.adb_port) { throw "MuMu $index isn't open. Open it in MuMu first" }
    $place = "127.0.0.1:$([int]$about.adb_port)"
    [void](Invoke-Tool $script:adb "-P $adbPort connect $place")
    "-P $adbPort -s $place"
}

function Invoke-Phone($index, $script, $secs = 7) {
    $at = Connect-Phone $index
    $code = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($script.Replace("`r", '')))
    $said = [Text.Encoding]::UTF8.GetString((Invoke-Tool $script:adb "$at shell `"run-as com.termux /system/bin/su -c 'echo $code | base64 -d | sh'`"" $secs)).Trim()
    if (-not $said) { throw "No answer from MuMu $index. Turn on ADB debug there (Device Settings > Developer options) and check that Termux has root" }
    ($said -split "`n")[-1].Trim()
}

function Get-Shot($index) {
    $at = Connect-Phone $index
    $png = Invoke-Tool $script:adb "$at exec-out screencap -p"
    if ($png.Length -lt 100 -or $png[0] -ne 0x89 -or $png[1] -ne 0x50) { throw "Can't get a picture. Turn on ADB debug in MuMu $index (Device Settings > Developer options)" }
    , $png
}

function Start-Rejoiner($index) {
    Invoke-Phone $index @"
b=/data/data/com.termux/files/usr/bin
h=/data/data/com.termux/files/home
l=`$h/looni
up() { pgrep -f 'bin/rejoi[n] run' > /dev/null; }
[ -x `$b/rejoin ] || { echo "The rejoiner isn't installed there"; exit; }
up && { echo "It's already running"; exit; }
mkdir -p `$l
rm -f `$l/pause `$h/.rejoin_pause
REJOIN_START=1 setsid `$b/python `$b/rejoin run > `$l/rejoin.log 2>&1 < /dev/null &
sleep 3
up && echo ok || { echo "It didn't start"; tail -n 1 `$l/rejoin.log; }
"@
}

function Set-Options($index, $options) {
    $code = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($options))
    Invoke-Phone $index "b=/data/data/com.termux/files/usr/bin; echo $code | base64 -d | `$b/python `$b/rejoin set"
}

function Send-Key($index, $key) {
    if ($key -cnotmatch '^[A-Za-z0-9_-]{8,200}$') { throw "That doesn't look like a Delta key" }
    Invoke-Phone $index "b=/data/data/com.termux/files/usr/bin; echo $key | `$b/python `$b/rejoin key" 110
}

function Send-Reply($context, $code, $type, $text) {
    $reply = $context.Response
    $reply.StatusCode = $code
    $reply.ContentType = $(if ($text -is [byte[]]) { $type } else { "$type; charset=utf-8" })
    $reply.Headers.Add('Cache-Control', 'no-store')
    $reply.Headers.Add('X-Content-Type-Options', 'nosniff')
    $reply.Headers.Add('X-Frame-Options', 'DENY')
    $reply.Headers.Add('Content-Security-Policy', "default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; connect-src 'self'; img-src data: blob:; base-uri 'none'; form-action 'none'; frame-ancestors 'none'")
    $bytes = $(if ($text -is [byte[]]) { , $text } else { , [Text.Encoding]::UTF8.GetBytes($text) })
    $reply.ContentLength64 = $bytes.Length
    $reply.OutputStream.Write($bytes, 0, $bytes.Length)
    $reply.Close()
}

function Start-Listener {
    foreach ($port in 4488..4492) {
        $url = "http://localhost:$port/"
        $try = New-Object Net.HttpListener
        $try.Prefixes.Add($url)
        try {
            $try.Start()
            $script:listener = $try
            return $url
        } catch {
            try { $other = (Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 3).Content } catch { $other = '' }
            if ($other -match '<title>(Looni|Roblox) Rejoiner') { return $url }
        }
    }
    throw 'Ports 4488 to 4492 are all in use.'
}

$adbPort = 5047
$build = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes($page)), 0, 8)
$script:beat = $script:looked = $script:asked = [DateTime]::MinValue
$new = Get-Update
if ($new) { Invoke-Expression $new; return }
try {
    $script:shared = Find-Shared
    $url = Start-Listener
    if (-not $env:LOONI_QUIET) { Start-Process $url }
    if (-not $script:listener) { return }
    Write-Host "`n  Roblox Rejoiner dashboard: $url" -ForegroundColor Cyan
    Write-Host "  Keep this window open. Closing it only closes the dashboard, rejoining keeps going.`n"
    while ($true) {
        if (([DateTime]::UtcNow - $script:checked).TotalMinutes -gt 30 -and ($new = Get-Update)) {
            $env:LOONI_QUIET = '1'
            $script:listener.Close()
            $script:listener = $null
            Invoke-Expression $new
            return
        }
        $context = $null
        try {
            $wait = $script:listener.GetContextAsync()
            while (-not $wait.Wait(500)) { if (([DateTime]::UtcNow - $script:asked).TotalSeconds -lt 150) { Send-Beat } }
            $context = $wait.Result
            $request = $context.Request
            $route = "$($request.HttpMethod) $($request.Url.AbsolutePath)"
            if (-not $request.IsLocal) {
                Send-Reply $context 403 'text/plain' 'no'
            } elseif ($route -eq 'GET /') {
                Send-Reply $context 200 'text/html' $page
            } elseif ($request.Headers['X-Looni'] -ne '1') {
                Send-Reply $context 403 'text/plain' 'no'
            } elseif ($route -eq 'GET /api/state') {
                Send-Reply $context 200 'application/json' (Get-State)
            } elseif ($route -eq 'POST /api/do' -and $request.ContentLength64 -gt 0 -and $request.ContentLength64 -lt 1000) {
                $ok = Send-Order (New-Object IO.StreamReader($request.InputStream)).ReadToEnd()
                Send-Reply $context $(if ($ok) { 200 } else { 400 }) 'text/plain' "$ok"
            } elseif ($route -eq 'GET /api/shot') {
                try { Send-Reply $context 200 'image/png' (Get-Shot $request.QueryString['to']) } catch { Send-Reply $context 400 'text/plain' $_.Exception.Message }
            } elseif ($route -in 'POST /api/open', 'POST /api/start', 'POST /api/set', 'POST /api/key' -and $request.ContentLength64 -gt 0 -and $request.ContentLength64 -lt 3000) {
                $said = try {
                    $ask = (New-Object IO.StreamReader($request.InputStream)).ReadToEnd() | ConvertFrom-Json
                    if ($route -eq 'POST /api/open') { Open-Phone $ask.to ($ask.first -eq $true) } elseif ($route -eq 'POST /api/start') { Start-Rejoiner $ask.to } elseif ($route -eq 'POST /api/key') { Send-Key $ask.to "$($ask.key)".Trim() } else { Set-Options $ask.to "$($ask.set)" }
                } catch { $_.Exception.Message }
                Send-Reply $context $(if ($said -in 'ok', 'wait') { 200 } else { 400 }) 'text/plain' "$said"
            } else {
                Send-Reply $context 404 'text/plain' 'no'
            }
        } catch {
            Write-Host "  $($_.Exception.Message)" -ForegroundColor DarkYellow
            try { $context.Response.Abort() } catch { Start-Sleep -Milliseconds 200 }
        }
    }
} catch {
    Write-Host "`n  The dashboard couldn't start: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host '  Press Enter to close'
} finally {
    if ($script:listener) { $script:listener.Close() }
    if ($script:adb) { try { [void](Invoke-Tool $script:adb "-P $adbPort kill-server") } catch { } }
}
$null = 'looni-end'
