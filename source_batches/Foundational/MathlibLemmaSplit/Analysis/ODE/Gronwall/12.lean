import Mathlib

lemma gronwallBound_add_ε {δ K ε₁ ε₂ x : ℝ} :
    gronwallBound δ K (ε₁ + ε₂) x ≤
      gronwallBound δ K ε₁ x + gronwallBound 0 K ε₂ x := by
  sorry
