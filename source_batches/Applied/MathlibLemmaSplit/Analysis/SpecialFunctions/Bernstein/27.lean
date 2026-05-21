import Mathlib

-- 28. Characterization of ball in terms of gauge
lemma mem_ball_iff_gauge_lt
    {E : Type*} [Semiring ℝ] [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {U : Set E} (hU : Bornology.Absorbent ℝ U) (x : E) (r : ℝ) (hr : 0 < r) :
    x ∈ r • U ↔ gauge U x < r := by
  sorry
