import Mathlib

lemma meanValueInequality_segment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {x y : E} (L : ℝ)
    (hf : ContinuousOn f (Set.segment ℝ x y))
    (hfd : ∀ z ∈ Set.segment ℝ x y, HasFDerivAt f (ContinuousLinearMap.smulRight (1 : E →L[ℝ] E) (deriv (f ∘ fun t => x + t • (y - x)) 0)) z)
    (hbound : ∀ z ∈ Set.segment ℝ x y, ‖(Classical.choice (Classical.decEq E)) (y - x)‖ ≤ L) :
    ‖f y - f x‖ ≤ L * ‖y - x‖ := by
  sorry
