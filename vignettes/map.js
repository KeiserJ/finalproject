// Positions in the projected atlas. Small states use separate clickable labels.
const labels = {
  AL:[672,432], AK:[149,538], AZ:[208,382], AR:[564,391], CA:[79,284],
  CO:[332,290], FL:[779,522], GA:[737,429], ID:[193,159], IL:[615,270],
  IN:[666,267], IA:[540,227], KS:[456,309], KY:[693,321], LA:[563,467],
  ME:[921,95], MI:[684,186], MN:[523,138], MS:[617,437], MO:[556,312],
  MT:[287,100], NE:[435,239], NV:[138,251], NM:[311,393], NY:[828,173],
  NC:[797,352], ND:[429,104], OH:[724,253], OK:[473,377], OR:[103,134],
  PA:[806,225], SC:[776,391], SD:[430,172], TN:[674,361], TX:[434,469],
  UT:[227,269], VA:[801,305], WA:[124,64], WV:[763,284], WI:[595,167],
  WY:[308,195],
  HI:[269,574,"332,576 292,574"], VT:[815,77,"873,130 850,77 838,77"],
  NH:[865,44,"893,144 890,78 865,57"], MA:[975,163,"895,171 935,163 952,163"],
  RI:[975,198,"904,185 935,198 952,198"], CT:[975,233,"887,191 930,233 952,233"],
  NJ:[975,268,"862,229 924,268 952,268"], DE:[975,303,"854,261 918,303 952,303"],
  MD:[975,338,"826,258 898,338 952,338"]
};
const insets = { AK: "translate(58 85) scale(.87)", HI: "translate(16 -13)" };
const colors = ["#e8f0f5", "#c4d9e7", "#91b5cf", "#527fa2", "#2d567c", "#15344f"];
const bounds = [3, 5, 7, 10, 15];
const accent = "#882F46", blue = "#355F83", ink = "#192E48", neutral = "#e2e9ef";
const names = data.names;
const codes = Object.keys(names).sort((a,b) => names[a].localeCompare(names[b]));
const rows = Object.fromEntries(years.map(y => [y, new Map(data.rates[y].map(r => [r.state, r]))]));
const rate = r => r.homicide === null ? "NA" : r.homicide.toFixed(1) + (r.zero_count_conflict ? "*" : "");
const gap = (a,b) => Math.abs(Math.round(a.homicide * 10) - Math.round(b.homicide * 10)) / 10;
const matches = (y,s) => data.pairs[y].filter(p => p.a === s || p.b === s).map(p => p.a === s ? p.b : p.a);
const glyph = code => {
  const [x, y, line] = labels[code];
  const leader = line ? `<polyline points="${line}" stroke="#52667c" stroke-width="1.15" fill="none" pointer-events="none"/>
    <rect x="${x-22}" y="${y-14}" width="44" height="28" rx="2"/>` : "";
  return `<g data-state="${code}" role="button" tabindex="0">
    <path d="${data.paths[code]}" transform="${insets[code] || 'translate(0 0)'}" fill-rule="evenodd"/>
    ${leader}
    <text x="${x}" y="${y+5.5}" fill="currentColor" stroke="none" text-anchor="middle">${code}</text>
  </g>`;
};
root.innerHTML = `
  <div class="study-controls geo-controls">
    <label>Year<select id="map-year"></select></label>
    <label>Reference state<select id="map-state"></select></label>
    <div class="map-switch" role="group" aria-label="Map display">
      <button type="button" id="map-matches" aria-pressed="true">Matched states</button>
      <button type="button" id="map-rates" aria-pressed="false">Homicide rates</button>
    </div>
  </div>
  <div class="geo-hint">Select a state to see its matches. Hover over another state to compare trends, or select a year below.</div>
  <div class="geo-result" aria-live="polite"></div>
  <div class="study-key"></div>
  <div class="geo-frame">
    <svg class="study-map" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1016 620" role="group"
         aria-label="Homicide rates across the 50 US states" font-family="Segoe UI, Arial, sans-serif"
         font-size="17" font-weight="600" stroke-linejoin="round">
      <defs>
        <pattern id="unreported" width="7" height="7" patternUnits="userSpaceOnUse">
          <rect width="7" height="7" fill="#f8f9fb"/>
          <path d="M-1,1L1,-1 M0,7L7,0 M6,8L8,6" stroke="#a2b0be" stroke-width="2"/>
        </pattern>
      </defs>
      ${codes.map(glyph).join("")}
    </svg>
    <div class="map-tip" hidden aria-hidden="true"></div>
  </div>
  <div class="geo-flag"></div>
  <div class="history-label"></div>
  <div class="geo-years" role="group" aria-label="Select the year by number of matches"></div>
  <div class="geo-matches"></div>`;

const $ = selector => root.querySelector(selector);
const year = $("#map-year"), state = $("#map-state");
const tip = $(".map-tip"), map = $(".study-map");
const groups = [...map.querySelectorAll("g[data-state]")];
years.forEach(y => year.add(new Option(y, y)));
codes.forEach(s => state.add(new Option(names[s], s)));
state.value = "MA";
let showRates = false;

// Keep missing years as breaks. Both series share a zero baseline.
function trend(code) {
  const ref = state.value;
  const series = code === ref ? [ref] : [ref, code];
  const timeline = years.slice().reverse();
  const values = series.map(s => timeline.map(t => rows[t].get(s).homicide));
  const top = Math.max(2, Math.ceil(Math.max(...values.flat()) / 2) * 2);
  const x = i => 24 + i * 19, y = v => 68 - v / top * 60;
  const colors = ["#882f46", "#285f91"];
  const at = timeline.indexOf(year.value);
  const traces = values.map((vector,k) => {
    const path = vector.map((v,i) => v === null ? "" :
      (i && vector[i-1] !== null ? "L" : "M") + x(i) + "," + y(v)).join(" ");
    const dots = vector.map((v,i) => v === null ? "" :
      `<circle cx="${x(i)}" cy="${y(v)}" r="${i === at ? 3.7 : 1.9}" />`).join("");
    return `<g fill="${colors[k]}"><path d="${path}" stroke="${colors[k]}" fill="none"
      stroke-width="1.7" />${dots}</g>`;
  });
  return `<svg viewBox="0 0 228 88" width="228" height="88" font-size="11" fill="#505f72">
    <path d="M24 8H214 M24 68H214" stroke="#d3dde6"/>
    <path d="M${x(at)} 4V71" stroke="#7f91a2" stroke-dasharray="3 2"/>
    <text text-anchor="end" x="17" y="12">${top}</text><text x="17" y="71" text-anchor="end">0</text>
    <text x="24" y="84">2014</text><text x="214" y="84" text-anchor="end">2024</text>
    ${traces.join("")}</svg>` +
    series.map((s,i) => `<b style="color:${colors[i]}">${s} ${rate(rows[year.value].get(s))}</b>`).join(" ");
}

function showTip(el) {
  const code = el.dataset.state, y = year.value;
  const ref = rows[y].get(state.value), r = rows[y].get(code);
  const [x, top] = labels[code];
  let detail = r.homicide === null ? "Rate unavailable" : rate(r) + " per 100,000";
  if (code === state.value) detail += " · Reference";
  else if (ref.homicide !== null && r.homicide !== null) {
    const diff = gap(ref,r);
    detail += diff <= .5 ? " · Matched" : " · Unmatched";
  }
  tip.innerHTML = `<strong>${names[code]} · ${y}</strong><br>${detail}${trend(code)}`;
  tip.hidden = false;
  tip.style.left = Math.max(0,Math.min(map.clientWidth - tip.offsetWidth,
    map.clientWidth * x / 1016 - tip.offsetWidth / 2)) + "px";
  const above = map.clientHeight * top / 620 - tip.offsetHeight - 20;
  tip.style.top = (above >= 0 ? above : map.clientHeight * top / 620 + 20) + "px";
}
function hideTip() { tip.hidden = true; }
groups.forEach(el => {
  const choose = () => { state.value = el.dataset.state; draw(); };
  el.addEventListener("click", choose);
  el.addEventListener("keydown", e => {
    if (e.key === "Enter" || e.key === " ") { e.preventDefault(); choose(); }
  });
  el.addEventListener("pointerenter", e => { if (e.pointerType !== "touch") showTip(el); });
  el.addEventListener("pointerleave", hideTip);
  el.addEventListener("focus", () => showTip(el));
  el.addEventListener("blur", hideTip);
});
root.addEventListener("keydown", e => { if (e.key === "Escape") hideTip(); });

const buttons = years.slice().reverse().map(y => {
  const button = document.createElement("button");
  button.type = "button";
  button.addEventListener("click", () => { year.value = y; draw(); });
  $(".geo-years").appendChild(button);
  return {y, button};
});
function drawYears(s) {
  $(".history-label").textContent = "Number of states matching " + names[s] + " by year";
  const counts = buttons.map(({y}) => rows[y].get(s).homicide === null ? null : matches(y,s).length);
  const max = Math.max(1,...counts);
  buttons.forEach(({y,button},i) => {
    const n = counts[i], value = n === null ? "NA" : n;
    button.setAttribute("aria-pressed", y === year.value);
    button.setAttribute("aria-label", y + ", " + (n === null ? "rate unavailable" : n + (n === 1 ? " match" : " matches")));
    button.innerHTML = `<span>${value}</span><i style="height:${n / max * 2.4}rem"></i><b>${y}</b>`;
  });
}

function drawTable(s, y, others) {
  const display = $(".geo-matches");
  if (!others.length) { display.innerHTML = ""; return; }
  const ref = rows[y].get(s);
  const lines = others.map(code => {
    const r = rows[y].get(code);
    const pair = data.pairs[y].find(p => (p.a === s && p.b === code) || (p.a === code && p.b === s));
    const observable = years.filter(t => rows[t].get(s).homicide !== null && rows[t].get(code).homicide !== null);
    const together = observable.filter(t => matches(t,s).includes(code)).length;
    const link = "firearm-gaps.html?year=" + y + "&amp;pair=" + pair.a + "-" + pair.b + "#study-explorer";
    return `<tr><th scope="row"><a href="${link}">${names[code]}</a></th>
       <td>${rate(r)}</td><td>${gap(ref,r).toFixed(1)}</td><td>${together} / ${observable.length}</td></tr>`;
  });
  display.innerHTML = `<div class="pair-display"></div>
    <div class="geo-note">Years matched are shown out of years with both rates available, 2014–2024.
    Select a state name to compare firearm mortality for that pair in ${y}.</div>`;
  const table = document.createElement("table");
  table.innerHTML = `<caption>States matching ${names[s]} in ${y}</caption>
    <thead><tr><th scope="col">State</th><th scope="col">Rate</th><th scope="col">Absolute gap</th>
    <th scope="col">Years matched</th></tr></thead><tbody>${lines.join("")}</tbody>`;
  $(".pair-display").appendChild(table);
}

function legend() {
  const swatch = (color, text) => `<span><i style="background:${color}"></i>${text}</span>`;
  const key = showRates ? colors.map((color,i) =>
    swatch(color, ["&lt;3", "3–4.9", "5–6.9", "7–9.9", "10–14.9", "≥15"][i])).join("") +
    '<span><i class="outlined"></i>Reference</span>' :
    swatch(accent,"Reference") + swatch(blue,"Within 0.5") + swatch(neutral,"Other states");
  $(".study-key").innerHTML = key + '<span><i class="missing"></i>Missing</span>';
}

function draw() {
  hideTip();
  const s = state.value, y = year.value, ref = rows[y].get(s);
  const others = matches(y,s).sort((a,b) => gap(ref,rows[y].get(a)) - gap(ref,rows[y].get(b)) ||
    names[a].localeCompare(names[b]));
  $("#map-matches").setAttribute("aria-pressed", !showRates);
  $("#map-rates").setAttribute("aria-pressed", showRates);
  const summary = ref.homicide === null ? "Rate unavailable · No comparison possible" :
    rate(ref) + " per 100,000 · " + others.length + (others.length === 1 ? " match" : " matches");
  $(".geo-result").innerHTML = `<strong>${names[s]}, ${y}</strong><span>${summary}</span>`;
  const flagged = data.rates[y].filter(r => r.zero_count_conflict).map(r => names[r.state]);
  $(".geo-flag").textContent = flagged.length
    ? "* " + flagged.join(" and ") + " reported a zero rate despite a positive death count." : "";
  legend();
  for (const el of groups) {
    const code = el.dataset.state, r = rows[y].get(code);
    const selected = code === s, missing = r.homicide === null, match = others.includes(code);
    const bin = bounds.filter(v => r.homicide >= v).length;
    const fill = missing ? "url(#unreported)" : showRates ? colors[bin] :
      selected ? accent : match ? blue : neutral;
    const outline = selected && (showRates || missing);
    const lightText = !missing && (showRates ? bin >= 3 : match || selected);
    el.setAttribute("fill", fill);
    el.setAttribute("color", lightText ? "#fff" : ink);
    el.setAttribute("stroke", outline ? accent : "#fff");
    el.setAttribute("stroke-width", outline ? "3.8" : "1.6");
    el.setAttribute("aria-pressed", selected);
    el.setAttribute("aria-label", names[code] + ", " + y + ", " +
      (missing ? "rate unavailable" : rate(r) + " per 100,000") + (selected ? ", reference" : match ? ", matched" : ""));
  }
  drawYears(s);
  drawTable(s, y, others);
}
state.addEventListener("change", draw);
year.addEventListener("change", draw);
$("#map-matches").addEventListener("click", () => { showRates = false; draw(); });
$("#map-rates").addEventListener("click", () => { showRates = true; draw(); });
draw();
