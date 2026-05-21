import Mathlib

lemma upcrossingsBefore_decreasing_in_a
    {Ω} {a₁ a₂ b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (ha : a₁ ≤ a₂) :
    upcrossingsBefore a₁ b f N ω ≤ upcrossingsBefore a₂ b f N ω := by
  sorry
