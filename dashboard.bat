@set "LOONI_BAT=%~f0"&powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ([IO.File]::ReadAllText($env:LOONI_BAT) -split [char]10,2)[1]"&exit /b
$page = @'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Looni Rejoiner</title>
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Crect width='16' height='16' rx='4' fill='%235cc8d7'/%3E%3Cpath d='M5 3.5v9h6.5' fill='none' stroke='%23101214' stroke-width='2.4'/%3E%3C/svg%3E">
<style>
:root {
  color-scheme: dark;
  --ground: #101214; --card: #181b1f; --well: #121518; --line: #282d33; --ink: #f1f3f5; --soft: #9da6af;
  --accent: #5cc8d7; --good: #0aac23; --wait: #fbb315; --bad: #dc3c3d;
  font: 15px/1.45 "Segoe UI Variable Text", "Segoe UI", system-ui, sans-serif;
}
* { box-sizing: border-box; margin: 0; }
body { background: var(--ground); color: var(--ink); }
main { max-width: 1240px; margin: 0 auto; padding: 32px 24px 64px; }
header { display: flex; flex-wrap: wrap; gap: 16px 24px; align-items: end; justify-content: space-between; margin-bottom: 24px; }
h1 { font-size: 30px; line-height: 1.15; font-weight: 650; letter-spacing: -.01em; }
h2 { font-size: 17px; font-weight: 600; }
h3 { font-size: 15px; font-weight: 600; margin-bottom: 12px; }
p, .soft { color: var(--soft); }
.row { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
button {
  font: inherit; font-size: 14px; color: var(--ink); background: #20252a; border: 1px solid var(--line);
  border-radius: 8px; padding: 7px 14px; cursor: pointer;
}
button:hover { background: #2a3037; }
button:focus-visible, summary:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
button:disabled { opacity: .45; cursor: default; }
button.main { background: var(--accent); border-color: var(--accent); color: #0b1416; font-weight: 600; }
button.main:hover { background: #7dd6e2; }
button.spoiler { display: inline-block; max-width: 100%; padding: 0 6px; border: 0; border-radius: 4px; font: inherit; vertical-align: bottom; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; color: transparent; background: #3a4149; user-select: none; }
button.spoiler:hover { background: #4a525b; }
button.spoiler.on { color: inherit; background: #262b31; user-select: text; }
button.danger:hover { background: #4a2022; border-color: #6b2b2d; }
#say { min-height: 38px; margin: -16px 0 8px; padding: 8px 0; color: var(--soft); position: sticky; top: 0; z-index: 1; background: var(--ground); }
#say.bad { color: #ff8f8f; }
.cards { display: grid; grid-template-columns: repeat(auto-fill, minmax(min(100%, 330px), 1fr)); gap: 16px; align-items: start; }
.card { background: var(--card); border: 1px solid var(--line); border-radius: 12px; padding: 18px; display: flex; flex-direction: column; gap: 16px; min-width: 0; }
.card.odd { border-color: #7a5a14; }
.card > header { margin: 0; flex-wrap: nowrap; align-items: start; gap: 12px; }
.card h2, .name { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.card h2 + .soft { font-size: 13px; }
.mark { display: inline-flex; gap: 6px; align-items: center; font-size: 14px; white-space: nowrap; }
.mark svg { width: 16px; height: 16px; flex: none; }
.acc { display: grid; grid-template-columns: minmax(0, 1fr) auto; gap: 2px 12px; align-items: center; }
.acc + .acc { border-top: 1px solid var(--line); padding-top: 14px; }
.big { grid-column: 1 / -1; font-size: 28px; line-height: 1.2; font-weight: 650; font-variant-numeric: tabular-nums; }
.big.text { font-size: 22px; }
.big small { font-size: 14px; font-weight: 400; color: var(--soft); }
.facts { grid-column: 1 / -1; font-size: 13px; color: var(--soft); font-variant-numeric: tabular-nums; }
.end { margin-top: auto; display: grid; gap: 12px; }
.stats { display: grid; grid-template-columns: repeat(3, 1fr); background: var(--well); border-radius: 8px; padding: 8px 12px; font-variant-numeric: tabular-nums; }
.stats span { display: block; font-size: 12px; color: var(--soft); }
.track { grid-column: 1 / -1; margin-top: 8px; }
.track svg { display: block; width: 100%; height: 10px; border-radius: 3px; background: var(--well); }
.track div { display: flex; justify-content: space-between; margin-top: 4px; font-size: 12px; color: var(--soft); }
.shot { display: block; width: 100%; border-radius: 8px; background: var(--well); }
label { display: flex; gap: 10px; align-items: center; justify-content: space-between; padding: 9px 0; }
label.tall { display: block; }
label small { display: block; color: var(--soft); }
input { font: inherit; color: var(--ink); background: var(--well); border: 1px solid var(--line); border-radius: 8px; padding: 7px 10px; }
input[type=checkbox] { width: 18px; height: 18px; flex: none; accent-color: var(--accent); }
input[type=number] { width: 84px; flex: none; }
#plink { width: 100%; margin-top: 6px; -webkit-text-security: disc; }
input:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
details { border-top: 1px solid var(--line); padding-top: 12px; }
summary { cursor: pointer; font-size: 13px; color: var(--soft); width: max-content; border-radius: 4px; }
pre { margin-top: 10px; background: var(--well); border-radius: 8px; padding: 10px; max-height: 220px; overflow: auto; font: 12px/1.5 "Cascadia Mono", Consolas, monospace; color: #c6cdd3; white-space: pre-wrap; overflow-wrap: anywhere; }
.lower { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 380px), 1fr)); gap: 16px; margin-top: 16px; align-items: start; }
.panel { background: var(--card); border: 1px solid var(--line); border-radius: 12px; padding: 18px; min-width: 0; }
table { width: 100%; border-collapse: collapse; font-size: 14px; table-layout: fixed; }
td { padding: 7px 12px 7px 0; border-top: 1px solid var(--line); overflow-wrap: anywhere; vertical-align: top; }
td:last-child { padding-right: 0; }
tr:first-child td { border-top: 0; }
.when { width: 104px; color: var(--soft); font-variant-numeric: tabular-nums; }
.up { width: 92px; text-align: right; font-variant-numeric: tabular-nums; }
th { text-align: left; font-weight: 400; font-size: 12px; color: var(--soft); padding: 4px 0; }
th.up { text-align: right; }
@media (max-width: 520px) {
  .lower td { display: block; border-top: 0; padding: 0; width: auto; }
  .lower tr { display: block; padding: 8px 0; border-top: 1px solid var(--line); }
  .lower tr:first-child { border-top: 0; }
}
.empty { border: 1px dashed var(--line); border-radius: 12px; padding: 40px 24px; text-align: center; }
.empty h2 { margin-bottom: 6px; }
dialog { margin: auto; background: var(--card); color: var(--ink); border: 1px solid var(--line); border-radius: 12px; padding: 22px; max-width: 420px; }
dialog::backdrop { background: rgb(0 0 0 / .6); }
dialog p { margin: 8px 0 20px; }
dialog .row { justify-content: end; }
</style>
</head>
<body>
<main id="app"></main>
<dialog id="box"><h2 id="boxhead"></h2><p id="boxtext"></p><form method="dialog" class="row"><button value="no">Cancel</button><button value="yes" class="main" id="boxyes"></button></form></dialog>
<dialog id="prefs"><h2 id="prefshead"></h2><form method="dialog" autocomplete="off">
<label><span>Freeze check<small>Restarts Roblox if the screen freezes</small></span><input type="checkbox" id="pfreeze"></label>
<label><span>Daily summary<small>Posts your day on Discord</small></span><input type="checkbox" id="psummary"></label>
<label><span>Scheduled restart<small>Every how many hours in game, 0 is off</small></span><input type="number" id="phours" min="0" max="168" step="any" required></label>
<label class="tall">New private server link<small id="plinkhint"></small><input id="plink" spellcheck="false" maxlength="1000" placeholder="Leave empty to keep the current one"></label>
<label id="pallrow"><span>Save on every running instance</span><input type="checkbox" id="pall"></label>
<div class="row" style="margin-top:14px"><button value="no" formnovalidate>Cancel</button><button value="yes" class="main">Save</button></div></form></dialog>
<script>
const $ = (id) => document.getElementById(id);
const SVG = "http://www.w3.org/2000/svg";
const units = new Map(), busy = new Map(), waits = new Map();
const ward = new Map(), told = new Map(), shots = new Map();
const shown = new Set(), names = new Map(), displays = new Map();
let pattern = null;
let seen = [], found = true, said = ["", false], reached = 0, born = Date.now(), lost = false, rolling = false;

function h(tag, props, ...kids) {
  const el = ["svg", "path", "circle", "rect"].includes(tag) ? document.createElementNS(SVG, tag) : document.createElement(tag);
  for (const [k, v] of Object.entries(props || {})) if (v !== false && v != null) el.setAttribute(k, v === true ? "" : v);
  el.append(...kids.flat().filter((k) => k !== false && k != null && k !== ""));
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
const settled = (u) => u.s.paused || u.s.accounts.every((a) => a.status === "In Game" || a.status === "Banned");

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

const LOOK = { "In Game": "good", Banned: "bad", "No Internet": "bad", Stopped: "off", "Not running": "off", "No answer": "off" };
function mark(status) {
  const kind = LOOK[status] || "wait";
  const color = { good: "var(--good)", bad: "var(--bad)", wait: "var(--wait)", off: "var(--soft)" }[kind];
  const shape = { good: "M5 8.2l2.1 2.1L11 6", bad: "M5.7 5.7l4.6 4.6M10.3 5.7l-4.6 4.6", wait: "M8 4.8V8l2.2 1.4", off: "M5.5 8h5" }[status === "Paused" ? "" : kind] || "M6.5 5.6v4.8M9.5 5.6v4.8";
  return h("span", { class: "mark" },
    h("svg", { viewBox: "0 0 16 16", fill: "none", stroke: color, "stroke-width": "1.6", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true" },
      h("circle", { cx: 8, cy: 8, r: 6.6 }), h("path", { d: shape })),
    status);
}

const btn = (text, job, u, more = {}) => h("button", { type: "button", "data-do": job, "data-key": job, "data-id": u && u.id, ...more }, text);

const mode = (u) => u.s.mode.replace(/^Following (.*?)( - .*seen \d+s ago)$/, "Follows $1").replace(/^.* is the main account, .*$/, "Main account");

function doing(a, now) {
  if (a.status === "Rejoining" && a.next > now) return `Next try in ${brief(a.next - now)}`;
  if (a.status === "Joining") return `Loading for ${brief(now - a.since)}`;
  return { Rejoining: "About to join", Starting: "Getting ready", Paused: "Resume to rejoin", Waiting: "Waiting for the party leader", Banned: "Not watched anymore", "No Internet": "Waiting for the internet" }[a.status] || a.status;
}

function timeline(u, a) {
  if (!a.track || !a.track.length) return null;
  const now = nowOf(u), from = now - 86400, parts = { o: [], p: [], g: [], w: [], b: [] }, sum = { g: 0 };
  let drops = 0;
  a.track.forEach(([at, kind], i) => {
    const start = Math.max(from, at), end = i + 1 < a.track.length ? a.track[i + 1][0] : now;
    if (end <= start || !parts[kind]) return;
    sum[kind] = (sum[kind] || 0) + end - start;
    if (kind === "w" && i && a.track[i - 1][1] === "g") drops++;
    parts[kind].push(h("rect", { x: ((start - from) / 60).toFixed(1), y: 0, width: Math.max(kind === "g" ? 0 : 5, (end - start) / 60).toFixed(1), height: 10, fill: { g: "var(--good)", w: "var(--wait)", b: "var(--bad)", p: "#5f6b76", o: "#3a4149" }[kind] }));
  });
  const all = Math.max(1, now - Math.max(from, a.track[0][0])), pct = Math.min(100, Math.round((100 * sum.g) / Math.max(1, all - (sum.p || 0))));
  const text = `${pct}% in game, ${plural(drops, "drop")}`;
  return h("div", { class: "track", title: "Green: in game. Yellow: rejoining. Dark grey: rejoiner off. Light grey: paused. Red: banned." },
    h("svg", { viewBox: "0 0 1440 10", preserveAspectRatio: "none", role: "img", "aria-label": `Last ${span(all)}: ${text}` }, Object.values(parts).flat()),
    h("div", {}, h("span", {}, "24h ago"), h("span", {}, all < 86000 ? `Last ${span(all)}: ${text}` : text), h("span", {}, "now")));
}

function reasons(u) {
  const top = Object.entries(u.s.day.why || {}).sort((a, b) => b[1] - a[1]), more = top.slice(3).reduce((n, [, c]) => n + c, 0);
  return top.length ? `Why today: ${top.slice(0, 3).map(([text, n]) => `${n}x ${text}`).join(", ")}${more ? `, ${more}x other` : ""}` : "";
}

function account(u, a, many) {
  const now = nowOf(u), day = u.s.day.accounts[a.pkg], on = u.s.day.on;
  const inGame = a.status === "In Game";
  const facts = [
    day && on > 60 ? `Today ${Math.min(100, Math.round((100 * day.in) / on))}% in game` : null,
    day ? plural(day.rejoins, "rejoin") : null,
    day && day.best >= 60 ? `longest ${span(day.best)}` : null,
    a.fails > 1 && !inGame ? `${a.fails} failed tries in a row` : null,
  ].filter(Boolean).join(" · ");
  return h("div", { class: "acc", "data-key": a.pkg },
    h("div", { class: "name" }, person(a.name)),
    many ? mark(a.status) : h("span", {}),
    h("div", { class: inGame ? "big" : "big text" }, inGame ? [clock(now - a.game_since), " ", h("small", {}, "in game")] : doing(a, now)),
    h("div", { class: "facts" }, facts || "Nothing counted yet today"),
    timeline(u, a),
    many && h("div", { class: "row", style: "grid-column:1/-1;margin-top:8px" }, btn("Rejoin", "rejoin", u, { "data-pkg": a.pkg, "aria-label": "Rejoin this account", disabled: busy.has(u.id) || u.s.paused || a.status === "Banned" })));
}

function card(u) {
  const many = u.s.accounts.length > 1, off = busy.has(u.id), name = title(u), tag = u.s.index >= 0 ? `MuMu ${u.s.index}` : "";
  const who = people(u.s.accounts.map((a) => a.name));
  if (u.s.idle && isOpen(u) && !off) return idle(name, "Ready", "The rejoiner is open in Termux, but not started yet.", who, u.id, true);
  if (!isLive(u) && off) return idle(name, busy.get(u.id), "This can take a minute or two.", who, u.id);
  if (!isLive(u) && !isStopped(u) && u.s.accounts.length && u.s.accounts.every((a) => a.status === "Banned")) return idle(name, "Banned", "Every account here is banned from the experience, so the rejoiner stopped.", who, u.id);
  if (!isLive(u)) return idle(name, isStopped(u) ? "Stopped" : "Not running", `${u.s.index >= 0 ? "Press Start, or start it" : "Start it"} in Termux.`, who, u.id, u.s.index >= 0);
  const worst = ["Banned", "No Internet", "Rejoining", "Joining", "Starting", "Paused", "Waiting"].find((x) => u.s.accounts.some((a) => a.status === x)) || "In Game";
  return h("section", { class: ["In Game", "Paused", "Waiting"].includes(worst) ? "card" : "card odd", "aria-label": name, "data-key": u.id },
    h("header", {}, h("div", { style: "min-width:0" }, h("h2", { title: name }, name), h("div", { class: "soft" }, veil([tag !== name && tag, mode(u)].filter(Boolean).join(" · ")))), mark(worst)),
    u.s.accounts.map((a) => account(u, a, many)),
    shots.has(u.id) && (shots.get(u.id).url ? h("img", { class: "shot", src: shots.get(u.id).url, alt: `Screen of ${name}` }) : h("p", {}, "Getting the screen")),
    h("div", { class: "end" },
      reasons(u) && h("div", { class: "facts" }, veil(reasons(u))),
      h("div", { class: "stats" }, [["Uptime", clock(nowOf(u) - u.s.up)], ["CPU", `${Math.round(u.s.cpu)}%`], ["RAM", `${Math.round(u.s.ram)}%`]].map(([label, value]) => h("div", {}, h("span", {}, label), value))),
      h("div", { class: "row" },
        u.s.paused ? btn("Resume", "resume", u, { disabled: off }) : btn("Pause", "pause", u, { disabled: off }),
        btn(many ? "Rejoin all" : "Rejoin", "rejoin", u, { disabled: off || u.s.paused || u.s.accounts.every((a) => a.status === "Banned") }),
        u.s.news && btn(u.s.news === "restart" ? "Restart to finish update" : "Update", "update", u, { disabled: off || rolling }),
        u.s.index >= 0 && btn(shots.has(u.id) ? "Hide screen" : "Show screen", "shot", u),
        u.s.index >= 0 && u.s.settings && btn("Settings", "prefs", u, { disabled: off }),
        btn("Stop", "stop", u, { disabled: off, class: "danger" }),
        off && h("span", { class: "soft" }, busy.get(u.id))),
      h("details", {}, h("summary", {}, "Log"), h("pre", { tabindex: "0" }, u.s.log.length ? veil(u.s.log.join("\n")) : "Empty"))));
}

function idle(name, status, text, who, key, start) {
  return h("section", { class: "card", "aria-label": name, "data-key": key },
    h("header", {}, h("div", { style: "min-width:0" }, h("h2", { title: name }, name), h("div", { class: "soft" }, who)), mark(status)),
    h("p", {}, text),
    start && h("div", { class: "row" }, h("button", { type: "button", "data-do": "start", "data-id": key }, "Start")));
}

function silent() {
  const groups = new Map();
  for (const { age, text } of seen) {
    const m = /^(\w{1,20}) \d+ \d+ (-?\d+) [01]/.exec(text);
    if (!m || units.has(m[2]) || (m[2] < 0 && units.has(m[1])) || age > 604800) continue;
    const key = m[2] < 0 ? m[1] : `MuMu ${m[2]}`, g = groups.get(key) || { title: m[2] < 0 ? "Another device" : key, names: [], age, id: m[2] < 0 ? m[1] : m[2] };
    g.names.push(m[1]); g.age = Math.min(g.age, age); groups.set(key, g);
  }
  return [...groups].sort().map(([, g]) => g.age < 120
    ? busy.has(g.id) ? idle(g.title, busy.get(g.id), "This can take a minute or two.", people(g.names), g.id) : idle(g.title, "No answer", "It was just stopped, or it's on an older version. If it's running, use option 10 (Update) there, then stop it and start it again.", people(g.names), g.id)
    : idle(g.title, busy.get(g.id) || "Not running", `Last seen ${span(g.age)} ago. ${/^\d+$/.test(g.id) ? "Open it in MuMu and press Start" : "Start it in Termux"}.`, people(g.names), g.id, /^\d+$/.test(g.id) && !busy.has(g.id)));
}

function draw() {
  learn();
  const all = list(), live = lively(), accs = all.filter(isOpen).flatMap((u) => u.s.accounts), inGame = accs.filter((a) => a.status === "In Game").length;
  const early = Date.now() - born < 12000, quiet = early ? [] : silent(), anyNews = live.some((u) => u.s.news);
  const head = lost ? "Dashboard is closed" : accs.length ? `${inGame} of ${accs.length} in game` : early ? "Looking for your instances" : quiet.length ? "No instance is answering" : "Nothing running";
  document.title = accs.length && !lost ? `${inGame}/${accs.length} · Looni Rejoiner` : "Looni Rejoiner";
  const idleAll = lost || !live.length, paused = live.length && live.every((u) => u.s.paused);
  const past = all.flatMap((u) => u.s.history.map(([at, who, what]) => [at, who, what])).sort((a, b) => b[0] - a[0]).slice(0, 12);
  const party = live.find((u) => u.s.party && !u.s.party.ended), mine = new Set(all.flatMap((u) => u.s.accounts.map((a) => a.name.toLowerCase())));
  const mates = party ? party.s.party.mates.filter(([, name]) => !mine.has(name.replace(/^.*\((\w+)\)$/, "$1").toLowerCase())) : [];
  const today = new Date().toDateString();
  const clockAt = (d) => `${two(d.getHours())}:${two(d.getMinutes())}`;
  const when = (at) => { const d = new Date(at * 1000); return d.toDateString() === today ? clockAt(d) : `${d.toLocaleDateString(undefined, { month: "short", day: "numeric" })}, ${clockAt(d)}`; };
  const played = (what) => /^(.*?) · connected for (.+)$/.exec(what) || [what, what, ""];
  const next = h("main", { id: "app" },
    h("header", {},
      h("div", {}, h("h1", {}, head), h("p", {}, lost ? "Open the dashboard file again. Rejoining keeps going without it." : anyNews ? "A new version is available." : "Looni Rejoiner on this PC")),
      h("div", { class: "row" },
        names.size > 0 && btn(shown.size ? "Hide names" : "Show names", "names"),
        "Notification" in window && btn(alerts ? "Alerts are on" : "Turn on alerts", "alerts"),
        paused ? btn("Resume all", "all-resume", null, { disabled: idleAll }) : btn("Pause all", "all-pause", null, { disabled: idleAll }),
        btn("Rejoin all", "all-rejoin", null, { disabled: idleAll || paused }),
        btn("Update all", "all-update", null, { disabled: idleAll || rolling, class: anyNews ? "main" : null }))),
    h("div", { id: "say", role: "status", class: said[1] ? "bad" : null }, said[0]),
    lost ? null : all.length || quiet.length
      ? h("div", { class: "cards" }, all.map(card), quiet)
      : h("div", { class: "empty" }, early ? h("h2", {}, "One moment") : h("h2", {}, found ? "No instances yet" : "Can't find MuMu's shared folder"),
          h("p", {}, early ? "Running instances show up within a few seconds." : found ? "Start the rejoiner in MuMu and it shows up here." : "Start the rejoiner once in MuMu, then come back here.")),
    !lost && (past.length > 0 || party) && h("div", { class: "lower" },
      past.length > 0 && h("section", { class: "panel" }, h("h3", {}, "Recent rejoins"),
        h("table", {}, h("thead", {}, h("tr", {}, h("th", { class: "when" }, "Time"), h("th", {}, "Account"), h("th", {}, "Reason"), h("th", { class: "up", title: "How long it was in game before it dropped" }, "Uptime"))),
          h("tbody", {}, past.map(([at, who, what]) => h("tr", {}, h("td", { class: "when" }, when(at)), h("td", {}, person(who)), h("td", { class: "soft" }, veil(played(what)[1])), h("td", { class: "up" }, played(what)[2] || "–")))))),
      party && h("section", { class: "panel" }, h("h3", {}, party.s.party.locked ? "Party (locked)" : "Party"),
        mates.length ? h("table", {}, h("tbody", {}, mates.map(([rank, name, text, lead]) => h("tr", {}, h("td", {}, lead ? "👑 " : "👤 ", spoiler(name)), h("td", {}, h("span", { class: "mark", style: "white-space:normal" }, mark(["Not running", "Rejoining", "In Game"][rank]).firstChild, lead ? `${text} · Party Leader` : text))))))
          : h("p", {}, "Nobody else is in it right now."))));
  morph($("app"), next);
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
    const flags = u.s.accounts.map((a) => (a.status === "Banned" ? "An account got banned from the experience." : a.fails >= 3 && a.status !== "In Game" ? "An account can't stay in game." : ""));
    if (w.flags) flags.forEach((text, i) => text && text !== w.flags[i] && notify(u.id, title(u), text));
    Object.assign(w, { flags, name: title(u), off: isStopped(u) || u.s.idle || busy.has(u.id) || rolling || u.s.accounts.every((a) => a.status === "Banned") });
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

async function options(u) {
  const now = u.s.settings, live = lively().filter((x) => x.s.settings && x.s.index >= 0), box = $("prefs");
  $("prefshead").textContent = `${title(u)} settings`;
  $("pfreeze").checked = now.freeze_check; $("psummary").checked = now.summary; $("phours").value = now.restart_hours;
  $("plink").value = ""; $("pall").checked = false; $("pallrow").hidden = live.length < 2; $("pallrow").style.display = live.length < 2 ? "none" : "";
  $("plinkhint").textContent = now.party ? "Your party's link is used instead of this one." : now.many ? "Replaces the separate link of every account on it." : "";
  box.returnValue = "no"; box.showModal();
  await closed(box);
  const set = { freeze_check: $("pfreeze").checked, summary: $("psummary").checked, restart_hours: Number($("phours").value) }, link = $("plink").value.trim();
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
const say = (text, bad) => { said = [text, !!bad]; clearTimeout(hush); hush = setTimeout(() => rolling || say(""), 20000); draw(); };
const nap = (ms) => new Promise((r) => setTimeout(r, ms));

async function poll() {
  try {
    const got = await (await fetch("/api/state", { headers: { "X-Looni": "1" }, signal: AbortSignal.timeout(8000) })).json();
    const at = Date.now(), ids = new Set();
    if (at - reached > 15000) born = at;
    build = build || got.build;
    if (got.build !== build && !rolling && !busy.size && !document.querySelector("dialog[open]")) return location.reload();
    found = got.found; seen = got.seen; lost = false; reached = at;
    for (const { id, age, text } of got.live) {
      ids.add(id);
      try { const s = JSON.parse(text); const u = { id, age, at, s }; card(u); s.history.forEach(([a, b, c]) => a + b + c); if (s.party) s.party.mates.forEach(([a, b]) => b.trim()); units.set(id, u); } catch {}
    }
    watchdog();
    for (const id of shots.keys()) if (!isLive(units.get(id)) && !busy.has(id)) closeShot(id);
    for (const [id, u] of units) if (!ids.has(id) && Date.now() - u.at > 60000) units.delete(id);
    for (const [id, w] of waits) { const u = units.get(w.to); if (u && u.s.did.id === id) { waits.delete(id); w.done(u.s.did); } }
  } catch { if (Date.now() - reached > 9000) lost = true; }
  draw();
}

async function send(id, job, pkg, secs = 25) {
  const u = units.get(id), nonce = [...crypto.getRandomValues(new Uint8Array(6))].map((b) => b.toString(16).padStart(2, "0")).join("");
  busy.set(id, { pause: "Pausing", resume: "Resuming", rejoin: "Asking", update: "Updating", stop: "Stopping", start: "Starting" }[job]); draw();
  try {
    const answer = new Promise((done) => waits.set(nonce, { to: id, done }));
    const res = await fetch("/api/do", { method: "POST", headers: { "X-Looni": "1" }, body: JSON.stringify({ to: id, id: nonce, do: job, pkg: pkg || "" }) });
    if (!res.ok) throw 0;
    return await Promise.race([answer, nap(secs * 1000).then(() => ({ ok: false, text: "didn't answer" }))]);
  } catch { return { ok: false, text: "couldn't be reached" }; } finally { waits.delete(nonce); busy.delete(id); draw(); }
}

const closed = (box) => new Promise((r) => { box.onclose = () => box.open || r(); });

function sure(head, text, yes) {
  $("boxhead").textContent = head; $("boxtext").textContent = text; $("boxyes").textContent = yes;
  const box = $("box"); box.returnValue = "no"; box.showModal();
  return closed(box).then(() => box.returnValue === "yes");
}

async function roll(ids) {
  rolling = true;
  let fresh = 0;
  try {
    for (const [i, id] of ids.entries()) {
      const u = units.get(id), name = u ? title(u) : id, left = ids.length - i - 1;
      const rest = left ? " The rest weren't touched." : "";
      say(`Updating ${name}${ids.length > 1 ? ` (${i + 1} of ${ids.length})` : ""}`);
      const r = await send(id, "update", "", 180);
      if (!r.ok) return say(`${name}: ${r.text}.${rest}`, true);
      if (r.text !== "Updated") continue;
      fresh++;
      say(`${name} is updated. Waiting until it's back in game${left ? " before the next one" : ""}`);
      const until = Date.now() + 360000;
      while (!(isLive(units.get(id)) && settled(units.get(id)))) {
        if (units.has(id) && isStopped(units.get(id))) return say(`${name} was stopped.${rest}`, true);
        if (Date.now() > until) return say(`${name} is updated but isn't back in game after 6 minutes. Check its log.${rest}`, true);
        await nap(1000);
      }
    }
    say(fresh ? `Updated ${plural(fresh, "instance")}.` : "Already on the newest version.");
  } finally { rolling = false; draw(); }
}

document.addEventListener("click", async (e) => {
  const hidden = e.target.closest("button[data-spoil]");
  if (hidden) { const key = hidden.dataset.spoil; shown.delete(key) || shown.add(key); return draw(); }
  const b = e.target.closest("button[data-do]");
  if (!b || b.disabled) return;
  const { do: job, id, pkg } = b.dataset, u = units.get(id);
  if (job === "names") { const every = [...names.values()], on = shown.size; shown.clear(); if (!on) every.forEach((n) => shown.add(n)); return draw(); }
  if (job === "alerts") return toggleAlerts();
  if (job === "prefs") return options(u);
  if (job === "shot") { if (shots.has(id)) return closeShot(id); shots.set(id, { url: "", at: 0, busy: false }); draw(); return shoot(id); }
  if (job === "start") {
    const name = u ? title(u) : `MuMu ${id}`;
    busy.set(id, "Starting"); draw();
    const r = u && u.s.idle && isOpen(u) ? await send(id, "start") : await ask("/api/start", { to: id });
    busy.delete(id);
    return say(r.ok ? `${name}: started. It shows up here in a few seconds.` : `${name}: ${r.text}.`, !r.ok);
  }
  const full = u && title(u) + (u.s.index >= 0 && title(u) !== `MuMu ${u.s.index}` ? ` (MuMu ${u.s.index})` : "");
  if (job === "update" || job === "all-update") {
    const ids = id ? [id] : lively().filter((x) => !busy.has(x.id)).map((x) => x.id), news = ids.some((x) => units.get(x).s.news);
    if (await sure(id ? `Update ${full}?` : news ? `Update ${plural(ids.length, "instance")}?` : "Check for a new version?", `${news ? "This restarts Roblox" : "If there is one, this installs it and restarts Roblox"}${ids.length > 1 ? ", one instance at a time" : ""}. Your executor may ask for its key again.`, news ? "Update" : "Check and update")) roll(ids);
  } else if (job.startsWith("all-")) {
    const act = job.slice(4), ids = lively().filter((x) => !busy.has(x.id)).filter((x) => act === "rejoin" ? !x.s.paused : x.s.paused === (act === "resume")).map((x) => x.id);
    if (act === "rejoin" && !(await sure(`Rejoin on ${plural(ids.length, "instance")}?`, "This restarts Roblox on all of them.", "Rejoin all"))) return;
    const got = await Promise.all(ids.map((x) => send(x, act))), bad = ids.filter((_, i) => !got[i].ok);
    say(bad.length ? `No answer from ${bad.map((x) => title(units.get(x))).join(", ")}.` : `${{ pause: "Paused", resume: "Resumed", rejoin: "Rejoining" }[act]} ${plural(ids.length, "instance")}.`, bad.length);
  } else {
    if (job === "stop" && !(await sure(`Stop ${full}?`, "It stops rejoining until you press Start. To take a break, use Pause.", "Stop"))) return;
    const name = title(u), r = await send(id, job, pkg);
    say(r.ok ? `${name}: ${r.text}.` : `${name}: ${r.text}.`, !r.ok);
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
$Host.UI.RawUI.WindowTitle = 'Looni Rejoiner Dashboard'
$jobs = 'pause', 'resume', 'rejoin', 'restart', 'update', 'stop', 'start'

$source = 'https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/dashboard.bat'

function Get-Update {
    $script:checked = [DateTime]::UtcNow
    try {
        $new = [Text.Encoding]::UTF8.GetString((Invoke-WebRequest $source -UseBasicParsing -TimeoutSec 5).RawContentStream.ToArray())
        if ($new -ceq [IO.File]::ReadAllText($env:LOONI_BAT) -or -not $new.StartsWith('@set "LOONI_BAT=')) { return }
        $code = ($new -split [char]10, 2)[1]
        [void][ScriptBlock]::Create($code)
        [IO.File]::WriteAllText($env:LOONI_BAT, $new)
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
    $script:spots | ForEach-Object { [IO.Path]::Combine($_, 'Download\rejoiner') } | Where-Object { [IO.Directory]::Exists($_) } |
        Sort-Object { (Get-ChildItem -LiteralPath $_ -Force -File | Where-Object Name -ne '.web' | Measure-Object LastWriteTimeUtc -Maximum).Maximum } -Descending | Select-Object -First 1
}

function Read-Text($path) {
    $file = [IO.File]::Open($path, 'Open', 'Read', 'ReadWrite, Delete')
    try { (New-Object IO.StreamReader($file)).ReadToEnd() } finally { $file.Dispose() }
}

function Send-Beat {
    $now = [DateTime]::UtcNow
    if (-not $script:shared -or ($now - $script:beat).TotalSeconds -le 4) { return }
    try { [IO.File]::WriteAllText((Join-Path $script:shared '.web'), [string]$now.Ticks) } catch { }
    $script:beat = $now
}

function Get-State {
    $now = $script:asked = [DateTime]::UtcNow
    if (-not $script:shared -or (-not $script:any -and ($now - $script:looked).TotalSeconds -gt 4)) {
        $script:shared = Find-Shared
        $script:looked = $now
    }
    $live = @()
    $seen = @()
    if ($script:shared) {
        Send-Beat
        foreach ($file in Get-ChildItem -LiteralPath $script:shared -Force -File) {
            try {
                if ($file.Name -match '^\.web-([\w-]{1,20})$' -and $file.Length -lt 300KB -and $live.Count -lt 50) {
                    $live += @{ id = $Matches[1]; age = [Math]::Max(0, ($now - $file.LastWriteTimeUtc).TotalSeconds); text = Read-Text $file.FullName }
                } elseif ($file.Name -match '^\w{1,20}$' -and $file.Length -lt 60 -and $seen.Count -lt 200) {
                    $seen += @{ age = [Math]::Max(0, ($now - $file.LastWriteTimeUtc).TotalSeconds); text = "$($file.Name) $(Read-Text $file.FullName)" }
                }
            } catch { }
        }
    }
    $script:any = $live.Count -gt 0
    ConvertTo-Json -Compress -InputObject @{ found = [bool]$script:shared; live = $live; seen = $seen; build = $build }
}

function Send-Order($body) {
    $ask = $body | ConvertFrom-Json
    if ("$($ask.to)" -notmatch '^[\w-]{1,20}$' -or "$($ask.id)" -notmatch '^[a-z0-9]{6,20}$' -or $jobs -cnotcontains "$($ask.do)" -or "$($ask.pkg)" -notmatch '^[\w.]{0,100}$') { return $false }
    if (-not $script:shared) { return $false }
    $order = @{ id = "$($ask.id)"; at = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); do = "$($ask.do)" }
    if ($ask.pkg) { $order.pkg = "$($ask.pkg)" }
    $draft = Join-Path $script:shared ".tmp-$($ask.id)"
    [IO.File]::WriteAllText($draft, (ConvertTo-Json -Compress -InputObject $order))
    [IO.File]::Move($draft, (Join-Path $script:shared ".do-$($ask.to)-$($ask.id)"))
    $true
}

function Invoke-Tool($exe, $line) {
    $info = New-Object Diagnostics.ProcessStartInfo $exe, $line
    $info.UseShellExecute = $false
    $info.CreateNoWindow = $true
    $info.RedirectStandardInput = $true
    $info.RedirectStandardOutput = $true
    $tool = [Diagnostics.Process]::Start($info)
    try {
        $tool.StandardInput.Close()
        $data = New-Object IO.MemoryStream
        if (-not $tool.StandardOutput.BaseStream.CopyToAsync($data).Wait(7000)) { throw "MuMu didn't answer in time" }
        , $data.ToArray()
    } finally {
        if (-not $tool.HasExited) { try { $tool.Kill() } catch { } }
        $tool.Dispose()
    }
}

function Connect-Phone($index) {
    if ("$index" -notmatch '^\d{1,4}$') { throw 'That only works for MuMu instances' }
    if (-not $script:adb) {
        $folder = foreach ($app in Get-Apps) { foreach ($sub in 'nx_main', 'shell') { [IO.Path]::Combine($app.InstallLocation.Trim('"'), $sub) } }
        $folder = $folder | Where-Object { [IO.File]::Exists("$_\adb.exe") -and [IO.File]::Exists("$_\MuMuManager.exe") } | Select-Object -First 1
        if (-not $folder) { throw "Can't find MuMu on this PC" }
        $script:manager = "$folder\MuMuManager.exe"
        $info = New-Object Diagnostics.ProcessStartInfo "$folder\adb.exe", "-P $adbPort start-server"
        $info.WindowStyle = 'Hidden'
        [void][Diagnostics.Process]::Start($info).WaitForExit(7000)
        $script:adb = "$folder\adb.exe"
    }
    $about = [Text.Encoding]::UTF8.GetString((Invoke-Tool $script:manager "info -v $index")) | ConvertFrom-Json
    if (-not $about.is_android_started -or -not $about.adb_port) { throw "MuMu $index isn't open. Open it in MuMu first" }
    $place = "127.0.0.1:$([int]$about.adb_port)"
    [void](Invoke-Tool $script:adb "-P $adbPort connect $place")
    "-P $adbPort -s $place"
}

function Invoke-Phone($index, $script) {
    $at = Connect-Phone $index
    $code = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($script.Replace("`r", '')))
    $said = [Text.Encoding]::UTF8.GetString((Invoke-Tool $script:adb "$at shell `"run-as com.termux /system/bin/su -c 'echo $code | base64 -d | sh'`"")).Trim()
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
up() { pgrep -f 'bin/rejoi[n] run' > /dev/null; }
[ -x `$b/rejoin ] || { echo "The rejoiner isn't installed there"; exit; }
up && { echo "It's already running"; exit; }
rm -f `$h/.rejoin_pause
setsid `$b/python `$b/rejoin run > `$h/rejoin.log 2>&1 < /dev/null &
sleep 3
up && echo ok || { echo "It didn't start"; tail -n 1 `$h/rejoin.log; }
"@
}

function Set-Options($index, $options) {
    $code = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($options))
    Invoke-Phone $index "b=/data/data/com.termux/files/usr/bin; echo $code | base64 -d | `$b/python `$b/rejoin set"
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
            if ($other -match '<title>Looni Rejoiner') { return $url }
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
    Write-Host "`n  Looni Rejoiner dashboard: $url" -ForegroundColor Cyan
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
            if ($route -eq 'GET /') {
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
            } elseif ($route -in 'POST /api/start', 'POST /api/set' -and $request.ContentLength64 -gt 0 -and $request.ContentLength64 -lt 3000) {
                $said = try {
                    $ask = (New-Object IO.StreamReader($request.InputStream)).ReadToEnd() | ConvertFrom-Json
                    if ($route -eq 'POST /api/start') { Start-Rejoiner $ask.to } else { Set-Options $ask.to "$($ask.set)" }
                } catch { $_.Exception.Message }
                Send-Reply $context $(if ($said -eq 'ok') { 200 } else { 400 }) 'text/plain' "$said"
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
