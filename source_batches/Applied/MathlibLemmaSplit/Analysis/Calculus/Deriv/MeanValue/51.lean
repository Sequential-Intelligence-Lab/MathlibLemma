import Mathlib

lemma meanValueTheorem_segment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {x y : E} {f' : E → ContinuousLinearMap ℝ E ℝ}
    (hfd : ∀ z ∈ Set.segment ℝ x y, HasFDerivAt f (f' z) z)
    (hfcont : ContinuousOn f (Set.segment ℝ x y)) :
    ∃ z ∈ Set.segment ℝ x y, f y - f x = f' z (y - x) := by
  sorry
