import { computeBenchPlan } from "./bench.js";
const els = ["mass", "vol", "aliq", "mw"].map((id) => document.getElementById(id));
const out = document.getElementById("out");
function update() {
  try {
    const r = computeBenchPlan({ vialMassMg: Number(els[0].value), solventMl: Number(els[1].value), aliquotUl: Number(els[2].value), mwDa: Number(els[3].value) || 0 });
    out.textContent = "";
    for (const line of [
      "Concentration: " + r.mgPerMl + " mg/mL (" + r.ugPerUl + " µg/µL)",
      "Full Aliquots: " + r.fullAliquots + " tubes",
      "Mass / Tube: " + r.massPerAliquotUg + " µg",
      "Remainder: " + r.remainderUl + " µL",
      "Molarity: " + (r.molarityUm ? r.molarityUm + " µM" : "N/A"),
    ]) {
      const div = document.createElement("div");
      div.textContent = line;
      out.appendChild(div);
    }
  } catch (e) { out.textContent = e.message; }
}
els.forEach((el) => el.addEventListener("input", update));
update();
