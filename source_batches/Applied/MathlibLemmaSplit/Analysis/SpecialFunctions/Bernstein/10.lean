import Mathlib

-- 11. Gauge is subadditive on a convex absorbent balanced set
lemma gauge_add_le
    {E : Type*} [Semiring ℝ] [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {U : Set E} (hUconv : Convex ℝ U) (hUabs : Bornology.Absorbent ℝ U) :
    ∀ x y, gauge U (x + y) ≤ gauge U x + gauge U y := by
  sorry
