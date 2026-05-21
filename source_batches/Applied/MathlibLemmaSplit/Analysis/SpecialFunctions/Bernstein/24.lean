import Mathlib

-- 25. A lemma relating gauge with Minkowski functional of convex balanced absorbent set
lemma gauge_eq_infi
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {U : Set E} (hUconv : Convex ℝ U) (hUbal : Bornology.Balanced ℝ U)
    (hUabs : Bornology.Absorbent ℝ U) :
    ∀ x, gauge U x =
      sInf {r : ℝ | 0 < r ∧ x ∈ r • U} := by
  sorry
