import Mathlib

lemma norm_le_gronwallBound_of_norm_deriv_le
    {f f' : ℝ → E} {δ K ε a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (ha : ‖f a‖ ≤ δ)
    (bound : ∀ x ∈ Icc a b, ‖f' x‖ ≤ K * ‖f x‖ + ε) :
    ∀ x ∈ Icc a b, ‖f x‖ ≤ gronwallBound δ K ε (x - a) := by
  sorry
