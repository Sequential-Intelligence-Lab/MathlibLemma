import Mathlib

lemma le_gronwallBound_of_liminf_deriv_right_le'
    {f f' : ℝ → ℝ} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ico a b, HasDerivWithinAt f (f' x) (Ici x) x)
    (ha : f a ≤ δ)
    (bound : ∀ x ∈ Ico a b, f' x ≤ K * f x + ε) :
    ∀ x ∈ Icc a b, f x ≤ gronwallBound δ K ε (x - a) := by
  sorry
