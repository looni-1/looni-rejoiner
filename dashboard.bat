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
.meta { font-size: 13px; color: var(--soft); }
details { border-top: 1px solid var(--line); padding-top: 12px; }
summary { cursor: pointer; font-size: 13px; color: var(--soft); width: max-content; border-radius: 4px; }
pre { margin-top: 10px; background: var(--well); border-radius: 8px; padding: 10px; max-height: 220px; overflow: auto; font: 12px/1.5 "Cascadia Mono", Consolas, monospace; color: #c6cdd3; white-space: pre-wrap; overflow-wrap: anywhere; }
.lower { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 380px), 1fr)); gap: 16px; margin-top: 16px; align-items: start; }
.panel { background: var(--card); border: 1px solid var(--line); border-radius: 12px; padding: 18px; min-width: 0; }
table { width: 100%; border-collapse: collapse; font-size: 14px; table-layout: fixed; }
td { padding: 7px 12px 7px 0; border-top: 1px solid var(--line); overflow-wrap: anywhere; vertical-align: top; }
td:last-child { padding-right: 0; }
tr:first-child td { border-top: 0; }
td.when { width: 74px; color: var(--soft); font-variant-numeric: tabular-nums; }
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
<script>
const $ = (id) => document.getElementById(id);
const SVG = "http://www.w3.org/2000/svg";
const units = new Map(), busy = new Map(), waits = new Map();
const shown = new Set(), names = new Map(), displays = new Map();
let pattern = null;
let seen = [], found = true, said = ["", false], reached = 0, born = Date.now(), lost = false, rolling = false;

function h(tag, props, ...kids) {
  const el = ["svg", "path", "circle"].includes(tag) ? document.createElementNS(SVG, tag) : document.createElement(tag);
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
const isLive = (u) => u && !isStopped(u) && u.age + (Date.now() - u.at) / 1000 < 20;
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
  return { Rejoining: "About to join", Starting: "Getting ready", Paused: "Resume to rejoin", Banned: "Not watched anymore", "No Internet": "Waiting for the internet" }[a.status] || a.status;
}

function account(u, a, many) {
  const now = nowOf(u), day = u.s.day.accounts[a.pkg], on = u.s.day.on;
  const inGame = a.status === "In Game";
  const facts = [
    day && on > 60 ? `Today ${Math.min(100, Math.round((100 * day.in) / on))}% in game` : null,
    day ? plural(day.rejoins, "rejoin") : null,
    a.fails > 1 && !inGame ? `${a.fails} failed tries in a row` : null,
  ].filter(Boolean).join(" · ");
  return h("div", { class: "acc", "data-key": a.pkg },
    h("div", { class: "name" }, person(a.name)),
    many ? mark(a.status) : h("span", {}),
    h("div", { class: inGame ? "big" : "big text" }, inGame ? [clock(now - a.game_since), " ", h("small", {}, "in game")] : doing(a, now)),
    h("div", { class: "facts" }, facts || "Nothing counted yet today"),
    many && h("div", { class: "row", style: "grid-column:1/-1;margin-top:8px" }, btn("Rejoin", "rejoin", u, { "data-pkg": a.pkg, "aria-label": "Rejoin this account", disabled: busy.has(u.id) || u.s.paused || a.status === "Banned" })));
}

function card(u) {
  const many = u.s.accounts.length > 1, off = busy.has(u.id), name = title(u), tag = u.s.index >= 0 ? `MuMu ${u.s.index}` : "";
  const who = people(u.s.accounts.map((a) => a.name));
  if (!isLive(u) && off) return idle(name, busy.get(u.id), "This can take a minute or two.", who, u.id);
  if (!isLive(u) && !isStopped(u) && u.s.accounts.every((a) => a.status === "Banned")) return idle(name, "Banned", "Every account here is banned from the experience, so the rejoiner stopped.", who, u.id);
  if (!isLive(u)) return idle(name, isStopped(u) ? "Stopped" : "Not running", "Start it again in Termux with option 1 or 2.", who, u.id);
  const worst = ["Banned", "No Internet", "Rejoining", "Joining", "Starting", "Paused"].find((x) => u.s.accounts.some((a) => a.status === x)) || "In Game";
  return h("section", { class: worst === "In Game" || worst === "Paused" ? "card" : "card odd", "aria-label": name, "data-key": u.id },
    h("header", {}, h("div", { style: "min-width:0" }, h("h2", { title: name }, name), h("div", { class: "soft" }, veil([tag !== name && tag, mode(u)].filter(Boolean).join(" · ")))), mark(worst)),
    u.s.accounts.map((a) => account(u, a, many)),
    h("div", { class: "end" },
      h("div", { class: "meta" }, `CPU ${Math.round(u.s.cpu)}% · RAM ${Math.round(u.s.ram)}% · running for ${span(nowOf(u) - u.s.up)}`),
      h("div", { class: "row" },
        u.s.paused ? btn("Resume", "resume", u, { disabled: off }) : btn("Pause", "pause", u, { disabled: off }),
        btn(many ? "Rejoin all" : "Rejoin", "rejoin", u, { disabled: off || u.s.paused || u.s.accounts.every((a) => a.status === "Banned") }),
        u.s.news && btn(u.s.news === "restart" ? "Restart to finish update" : "Update", "update", u, { disabled: off || rolling }),
        btn("Stop", "stop", u, { disabled: off, class: "danger" }),
        off && h("span", { class: "soft" }, busy.get(u.id))),
      h("details", {}, h("summary", {}, "Log"), h("pre", { tabindex: "0" }, u.s.log.length ? veil(u.s.log.join("\n")) : "Empty"))));
}

function idle(name, status, text, who, key) {
  return h("section", { class: "card", "aria-label": name, "data-key": key },
    h("header", {}, h("div", { style: "min-width:0" }, h("h2", { title: name }, name), h("div", { class: "soft" }, who)), mark(status)),
    h("p", {}, text));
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
    ? idle(g.title, "No answer", "It was just stopped, or it's on an older version. If it's running, use option 10 (Update) there, then stop it and start it again.", people(g.names), g.id)
    : idle(g.title, "Not running", `Last seen ${span(g.age)} ago. Start it in Termux with option 1 or 2.`, people(g.names), g.id));
}

function draw() {
  learn();
  const all = list(), live = lively(), accs = live.flatMap((u) => u.s.accounts), inGame = accs.filter((a) => a.status === "In Game").length;
  const early = Date.now() - born < 12000, quiet = early ? [] : silent(), anyNews = live.some((u) => u.s.news);
  const head = lost ? "Dashboard is closed" : accs.length ? `${inGame} of ${accs.length} in game` : early ? "Looking for your instances" : quiet.length ? "No instance is answering" : "Nothing running";
  document.title = accs.length && !lost ? `${inGame}/${accs.length} · Looni Rejoiner` : "Looni Rejoiner";
  const idleAll = lost || !live.length, paused = live.length && live.every((u) => u.s.paused);
  const past = all.flatMap((u) => u.s.history.map(([at, who, what]) => [at, who, what])).sort((a, b) => b[0] - a[0]).slice(0, 12);
  const party = live.find((u) => u.s.party && !u.s.party.ended), mine = new Set(all.flatMap((u) => u.s.accounts.map((a) => a.name.toLowerCase())));
  const mates = party ? party.s.party.mates.filter(([, name]) => !mine.has(name.replace(/^.*\((\w+)\)$/, "$1").toLowerCase())) : [];
  const today = new Date().toDateString();
  const when = (at) => { const d = new Date(at * 1000); return d.toDateString() === today ? `${two(d.getHours())}:${two(d.getMinutes())}` : d.toLocaleDateString(undefined, { month: "short", day: "numeric" }); };
  const next = h("main", { id: "app" },
    h("header", {},
      h("div", {}, h("h1", {}, head), h("p", {}, lost ? "Open the dashboard file again. Rejoining keeps going without it." : anyNews ? "A new version is available." : "Looni Rejoiner on this PC")),
      h("div", { class: "row" },
        paused ? btn("Resume all", "all-resume", null, { disabled: idleAll }) : btn("Pause all", "all-pause", null, { disabled: idleAll }),
        btn("Rejoin all", "all-rejoin", null, { disabled: idleAll || paused }),
        btn("Update all", "all-update", null, { disabled: idleAll || rolling, class: anyNews ? "main" : null }))),
    h("div", { id: "say", role: "status", class: said[1] ? "bad" : null }, said[0]),
    lost ? null : all.length || quiet.length
      ? h("div", { class: "cards" }, all.map(card), quiet)
      : h("div", { class: "empty" }, early ? h("h2", {}, "One moment") : h("h2", {}, found ? "No instances yet" : "Can't find MuMu's shared folder"),
          h("p", {}, early ? "Running instances show up within a few seconds." : found ? "Start the rejoiner in MuMu (option 1 or 2) and it shows up here." : "Start the rejoiner once in MuMu, then come back here.")),
    !lost && (past.length > 0 || party) && h("div", { class: "lower" },
      past.length > 0 && h("section", { class: "panel" }, h("h3", {}, "Recent rejoins"),
        h("table", {}, h("tbody", {}, past.map(([at, who, what]) => h("tr", {}, h("td", { class: "when" }, when(at)), h("td", {}, person(who)), h("td", { class: "soft" }, veil(what))))))),
      party && h("section", { class: "panel" }, h("h3", {}, party.s.party.locked ? "Party (locked)" : "Party"),
        mates.length ? h("table", {}, h("tbody", {}, mates.map(([rank, name, text]) => h("tr", {}, h("td", {}, spoiler(name)), h("td", {}, h("span", { class: "mark", style: "white-space:normal" }, mark(["Not running", "Rejoining", "In Game"][rank]).firstChild, text))))))
          : h("p", {}, "Nobody else is in it right now."))));
  morph($("app"), next);
}

let hush;
const say = (text, bad) => { said = [text, !!bad]; clearTimeout(hush); hush = setTimeout(() => rolling || say(""), 20000); draw(); };
const nap = (ms) => new Promise((r) => setTimeout(r, ms));

async function poll() {
  try {
    const got = await (await fetch("/api/state", { headers: { "X-Looni": "1" }, signal: AbortSignal.timeout(8000) })).json();
    const at = Date.now(), ids = new Set();
    if (at - reached > 15000) born = at;
    found = got.found; seen = got.seen; lost = false; reached = at;
    for (const { id, age, text } of got.live) {
      ids.add(id);
      try { const s = JSON.parse(text); const u = { id, age, at, s }; card(u); s.history.forEach(([a, b, c]) => a + b + c); if (s.party) s.party.mates.forEach(([a, b]) => b.trim()); units.set(id, u); } catch {}
    }
    for (const [id, u] of units) if (!ids.has(id) && Date.now() - u.at > 60000) units.delete(id);
    for (const [id, w] of waits) { const u = units.get(w.to); if (u && u.s.did.id === id) { waits.delete(id); w.done(u.s.did); } }
  } catch { if (Date.now() - reached > 9000) lost = true; }
  draw();
}

async function send(id, job, pkg, secs = 25) {
  const u = units.get(id), nonce = [...crypto.getRandomValues(new Uint8Array(6))].map((b) => b.toString(16).padStart(2, "0")).join("");
  busy.set(id, { pause: "Pausing", resume: "Resuming", rejoin: "Asking", update: "Updating", stop: "Stopping" }[job]); draw();
  try {
    const answer = new Promise((done) => waits.set(nonce, { to: id, done }));
    const res = await fetch("/api/do", { method: "POST", headers: { "X-Looni": "1" }, body: JSON.stringify({ to: id, id: nonce, do: job, pkg: pkg || "" }) });
    if (!res.ok) throw 0;
    return await Promise.race([answer, nap(secs * 1000).then(() => ({ ok: false, text: "didn't answer" }))]);
  } catch { return { ok: false, text: "couldn't be reached" }; } finally { waits.delete(nonce); busy.delete(id); draw(); }
}

function sure(head, text, yes) {
  $("boxhead").textContent = head; $("boxtext").textContent = text; $("boxyes").textContent = yes;
  const box = $("box"); box.returnValue = "no"; box.showModal();
  return new Promise((r) => box.addEventListener("close", () => r(box.returnValue === "yes"), { once: true }));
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
    if (job === "stop" && !(await sure(`Stop ${full}?`, "It stops rejoining, and you can only start it again from Termux. To take a break, use Pause.", "Stop"))) return;
    const name = title(u), r = await send(id, job, pkg);
    say(r.ok ? `${name}: ${r.text}.` : `${name}: ${r.text}.`, !r.ok);
  }
});

(async () => { for (;;) { await poll(); await nap(2000); } })();
setInterval(draw, 1000);
document.addEventListener("visibilitychange", () => document.hidden || poll());
</script>
</body>
</html>
'@
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Host.UI.RawUI.WindowTitle = 'Looni Rejoiner Dashboard'
$jobs = 'pause', 'resume', 'rejoin', 'restart', 'update', 'stop'

function Get-Spots {
    $spots = @([IO.Path]::Combine([Environment]::GetFolderPath('MyDocuments'), 'MuMuSharedFolder'))
    $keys = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    $apps = try { Get-ItemProperty $keys -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like 'MuMu*' -and $_.InstallLocation } } catch { }
    foreach ($app in $apps) {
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

function Get-State {
    $now = [DateTime]::UtcNow
    $due = ($now - $script:beat).TotalSeconds -gt 4
    if (-not $script:shared -or ($due -and -not $script:any)) { $script:shared = Find-Shared }
    $live = @()
    $seen = @()
    if ($script:shared) {
        if ($due) {
            try { [IO.File]::WriteAllText((Join-Path $script:shared '.web'), [string]$now.Ticks) } catch { }
            $script:beat = $now
        }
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
    ConvertTo-Json -Compress -InputObject @{ found = [bool]$script:shared; live = $live; seen = $seen }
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

function Send-Reply($context, $code, $type, $text) {
    $reply = $context.Response
    $reply.StatusCode = $code
    $reply.ContentType = "$type; charset=utf-8"
    $reply.Headers.Add('Cache-Control', 'no-store')
    $reply.Headers.Add('X-Content-Type-Options', 'nosniff')
    $reply.Headers.Add('X-Frame-Options', 'DENY')
    $reply.Headers.Add('Content-Security-Policy', "default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; connect-src 'self'; img-src data:; base-uri 'none'; form-action 'none'; frame-ancestors 'none'")
    $bytes = [Text.Encoding]::UTF8.GetBytes($text)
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

$script:beat = [DateTime]::MinValue
try {
    $script:shared = Find-Shared
    $url = Start-Listener
    if (-not $env:LOONI_QUIET) { Start-Process $url }
    if (-not $script:listener) { return }
    Write-Host "`n  Looni Rejoiner dashboard: $url" -ForegroundColor Cyan
    Write-Host "  Keep this window open. Closing it only closes the dashboard, rejoining keeps going.`n"
    while ($true) {
        $context = $null
        try {
            $wait = $script:listener.GetContextAsync()
            while (-not $wait.Wait(500)) { }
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
}
