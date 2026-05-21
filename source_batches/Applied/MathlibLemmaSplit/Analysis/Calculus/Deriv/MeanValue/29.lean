import Mathlib

lemma deriv_nonneg_on_segment_of_convexOn {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {x y : ℝ} {f : ℝ → ℝ} (hf : ConvexOn ℝ (Set.Icc x y) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo x y)) :
    ∀ z ∈ Set.Ioo x y, 0 ≤ deriv f z := by
  sorry
