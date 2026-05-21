import Mathlib

lemma LipschitzOnWith_of_deriv_bdd {f : ℝ → ℝ} {C a b : ℝ}
    (hC : 0 ≤ C)
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hbound : ∀ x ∈ Set.Ioo a b, ‖deriv f x‖ ≤ C) :
    LipschitzOnWith C f (Set.Icc a b) := by
  sorry
