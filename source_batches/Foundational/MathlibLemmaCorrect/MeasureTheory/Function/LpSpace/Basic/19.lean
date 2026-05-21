import Mathlib

lemma MemLp.toLp_subtype_mk {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f : α → E}
    (hf : MeasureTheory.MemLp f p μ) :
    hf.toLp f = ⟨MeasureTheory.AEEqFun.mk f hf.1, hf.eLpNorm_mk_lt_top⟩ := by
  sorry
