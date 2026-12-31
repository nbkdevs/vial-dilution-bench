// Pure lab aliquot & stock concentration engine.
// For laboratory research use only. Not medical advice.
export function computeBenchPlan({ vialMassMg, solventMl, aliquotUl, mwDa = 0 }) {
  if (!(vialMassMg > 0) || !(solventMl > 0) || !(aliquotUl > 0)) {
    throw new Error("Vial mass, solvent volume, and aliquot size must be positive.");
  }
  const totalUl = solventMl * 1000;
  const mgPerMl = vialMassMg / solventMl;
  const ugPerUl = mgPerMl;
  const fullAliquots = Math.floor(totalUl / aliquotUl);
  const remainderUl = Math.round((totalUl - fullAliquots * aliquotUl) * 100) / 100;
  const massPerAliquotUg = Math.round((ugPerUl * aliquotUl) * 100) / 100;
  const molarityUm = mwDa > 0 ? Math.round(((mgPerMl / mwDa) * 1e6) * 100) / 100 : null;
  return {
    totalUl: Math.round(totalUl * 100) / 100,
    mgPerMl: Math.round(mgPerMl * 10000) / 10000,
    ugPerUl: Math.round(ugPerUl * 10000) / 10000,
    fullAliquots, remainderUl, massPerAliquotUg, molarityUm,
  };
}
