import Mathlib

lemma deriv_nonpos_on_segment_of_concaveOn {f : ℝ → ℝ} {x y : ℝ}
    (hf : ConcaveOn ℝ (Set.Icc x y) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo x y)) :
    ∀ z ∈ Set.Ioo x y, deriv f z ≤ 0 := by
  sorry
