import Mathlib

/-- If a function between metric spaces is Lipschitz with constant `K ≤ 1`, then it is
nonexpansive. -/
lemma LipschitzWith.nonexpansive {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {K : ℝ} (hK : K ≤ 1) (hf : LipschitzWith K f) :
    ∀ x y, dist (f x) (f y) ≤ dist x y := by
  sorry
