import Mathlib

-- 12. Gauge scales linearly for positive scalars on balanced sets
lemma gauge_smul_pos
    {E : Type*} [Semiring ℝ] [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {U : Set E} (hU : Bornology.Balanced ℝ U) {x : E} {c : ℝ} (hc : 0 < c) :
    gauge U (c • x) = c * gauge U x := by
  sorry
