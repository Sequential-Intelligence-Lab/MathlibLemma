import Mathlib

lemma domain_mvt_stronger {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {s : Set E} {x y : E} {f' : E → ContinuousLinearMap ℝ E ℝ}
    (hf : ∀ z ∈ s, HasFDerivWithinAt f (f' z) s z)
    (hs : Convex ℝ s) (hx : x ∈ s) (hy : y ∈ s) :
    ∃ z ∈ Set.segment ℝ x y, ‖f y - f x‖ ≤ ‖f' z‖ * ‖y - x‖ := by
  sorry
