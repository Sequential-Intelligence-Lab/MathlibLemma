import Mathlib

lemma deriv_bdd_of_LipschitzOnWith {f : ℝ → ℝ} {C a b : ℝ}
    (hC : 0 ≤ C)
    (hf : LipschitzOnWith C f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, ‖deriv f x‖ ≤ C := by
  sorry
