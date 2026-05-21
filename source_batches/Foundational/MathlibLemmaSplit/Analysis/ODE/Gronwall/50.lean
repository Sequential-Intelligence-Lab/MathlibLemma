import Mathlib

lemma gronwallBound_integral_bound
    {φ : ℝ → ℝ} {δ K ε a b : ℝ}
    (hφ : ContinuousOn φ (Icc a b))
    (hφineq : ∀ x ∈ Icc a b, φ x ≤ K * ∫ y in a..x, φ y + ε * (x - a))
    (hδ : φ a ≤ δ) :
    ∀ x ∈ Icc a b, φ x ≤ gronwallBound δ K ε (x - a) := by
  sorry
