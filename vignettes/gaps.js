// All candidate pairs and both gaps were computed by state_pairs() in R.
root.innerHTML = `
  <div class="study-controls">
    <label>Year<select id="gap-year"></select></label>
    <label>Matching criterion<select id="gap-rule">
      <option value="base">Within 0.5</option>
      <option value="wide">Within 1.0</option>
      <option value="region">Within 0.5 · same region</option>
    </select></label>
    <label>State pair<select id="gap-pair"></select></label>
  </div>
  <div class="pair-display" aria-live="polite"></div>
  <div class="study-bars" aria-hidden="true"></div>
  <div class="bar-axis"><span>0</span><span>5</span><span>10</span><span>15</span><span>20</span></div>
  <div class="bar-unit">Absolute difference in firearm mortality per 100,000 residents</div>
  <div class="study-answer" aria-live="polite"></div>`;
const year = root.querySelector("#gap-year");
const rule = root.querySelector("#gap-rule");
const pair = root.querySelector("#gap-pair");
const key = p => p.a + "–" + p.b;
let options;
years.forEach(y => year.add(new Option(y, y)));
// Links from the homicide map select the same year and qualifying pair.
const query = new URLSearchParams(window.location.search);
if (years.includes(query.get("year"))) year.value = query.get("year");
const initial = (query.get("pair") || "MA-UT").replace("-", "–");
function refresh() {
  const previous = pair.value || initial;
  options = data.pairs[year.value].filter(p =>
    p.homicide_gap <= (rule.value === "wide" ? 1 : 0.5) &&
    (rule.value !== "region" || p.same_region));
  pair.replaceChildren();
  for (const p of options) pair.add(new Option(key(p), key(p)));
  if (options.some(p => key(p) === previous)) pair.value = previous;
  else if (options.some(p => key(p) === "CA–MT")) pair.value = "CA–MT";
  draw();
}
function draw() {
  const p = options[pair.selectedIndex];
  const states = data.rates[year.value];
  const a = states.find(r => r.state === p.a);
  const b = states.find(r => r.state === p.b);
  const f = value => value.toFixed(1);
  const measure = (name, va, vb, gap) => `
      <tr><th scope="row">${name}</th><td>${f(va)}</td><td>${f(vb)}</td>
      <td><strong>${f(gap)}</strong></td></tr>`;
  const display = root.querySelector(".pair-display");
  display.innerHTML = `<div class="pair-title">${data.names[p.a]} <em>and</em> ${data.names[p.b]}</div>`;
  const table = document.createElement("table");
  table.innerHTML = `
    <thead><tr><th scope="col">Rate per 100,000</th><th scope="col">${p.a}</th>
    <th scope="col">${p.b}</th><th scope="col">Difference</th></tr></thead>
    <tbody>${measure("Homicide", a.homicide, b.homicide, p.homicide_gap)}
    ${measure("Firearm", a.firearm, b.firearm, p.firearm_gap)}</tbody>`;
  display.appendChild(table);
  // One bar per unit interval. Highlight only the bin containing the selected pair.
  const bins = Array(21).fill(0);
  for (const q of options) bins[Math.floor(q.firearm_gap)]++;
  const peak = Math.max(...bins);
  root.querySelector(".study-bars").innerHTML = bins.map((n,i) =>
    '<i style="height:' + (100 * n / peak) + '%" class="' +
    (i === Math.floor(p.firearm_gap) ? 'focus-bin' : '') + '"></i>').join("");
  const tail = options.filter(q => q.firearm_gap >= p.firearm_gap).length;
  const pct = (100 * tail / options.length).toFixed(1);
  const criterion = rule.value === "wide" ? "≤1.0" : "≤0.5";
  root.querySelector(".study-answer").innerHTML = "<strong>" + tail + " of " +
    options.length + " pairs (" + pct + "%)</strong> had a difference of at least " +
    f(p.firearm_gap) + " in " + year.value + ", including " + key(p) + ".<br><small>Homicide rate difference " + criterion +
    " per 100,000" + (rule.value === "region" ? ", same Census region" : "") + ".</small>";
}
year.addEventListener("change", refresh);
rule.addEventListener("change", refresh);
pair.addEventListener("change", draw);
refresh();
