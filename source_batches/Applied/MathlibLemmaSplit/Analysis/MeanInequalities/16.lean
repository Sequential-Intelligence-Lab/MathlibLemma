import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.young_inequality_mono_left
    {a₁ a₂ b p q : ℝ}
    (h : a₁ ≤ a₂) (hb : 0 ≤ b) (hpq : p.HolderConjugate q)
    (ha₁ : 0 ≤ a₁) (ha₂ : 0 ≤ a₂) :
    a₁ * b - (a₁ ^ p / p + b ^ q / q)
      ≤ a₂ * b - (a₂ ^ p / p + b ^ q / q) := by
  sorry
