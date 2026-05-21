import Mathlib

lemma derivWithin_neg_of_strictAntiOn {f : ℝ → ℝ} {D : Set ℝ}
    (hmono : StrictAntiOn f D)
    (hopen : IsOpen D)
    (hfd : DifferentiableOn ℝ f D) :
    ∀ x ∈ D, deriv f x ≤ 0 := by
  sorry
