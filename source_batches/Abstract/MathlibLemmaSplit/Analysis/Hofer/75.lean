import Mathlib

/-- If a function from a compact metric space to `ℝ` is uniformly continuous and
Lipschitz with small constant, then it is a contraction and has a unique fixed point. -/
lemma exists_unique_fixedPoint_of_contraction
    {X : Type*} [MetricSpace X] [CompactSpace X]
    (f : X → X) {K : ℝ} (hK0 : 0 ≤ K) (hK1 : K < 1)
    (hf : LipschitzWith K f) :
    ∃! x, f x = x := by
  sorry
