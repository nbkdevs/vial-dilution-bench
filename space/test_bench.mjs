import assert from "node:assert/strict";
import { computeBenchPlan } from "./bench.js";
const r = computeBenchPlan({ vialMassMg: 10, solventMl: 2, aliquotUl: 250, mwDa: 1000 });
assert.equal(r.mgPerMl, 5);
assert.equal(r.fullAliquots, 8);
assert.equal(r.remainderUl, 0);
assert.equal(r.massPerAliquotUg, 1250);
assert.equal(r.molarityUm, 5000);
console.log("vial-dilution-bench tests passed");
