import Mathlib

lemma upcrossingsBefore_increasing_in_b
    {Ω} {a b₁ b₂ : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (hb : b₁ ≤ b₂) :
    upcrossingsBefore a b₂ f N ω ≤ upcrossingsBefore a b₁ f N ω := by
  sorry
