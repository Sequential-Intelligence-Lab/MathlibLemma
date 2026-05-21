import Mathlib

lemma strictAntiOn_of_deriv_le_neg {f : ℝ → ℝ} {s : Set ℝ} {c : ℝ}
    (hc : c < 0)
    (hf : ContinuousOn f s)
    (hfd : DifferentiableOn ℝ f s)
    (hderiv : ∀ x ∈ s, deriv f x ≤ c) :
    StrictAntiOn f s := by
  sorry
