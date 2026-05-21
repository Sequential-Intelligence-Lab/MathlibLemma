import Mathlib

lemma upcrossingsBefore_le_of_no_crossing
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hab : a < b) {N : ℕ} {ω : Ω}
    (h : ∀ n ≤ N, f n ω ≤ a ∨ b ≤ f n ω) :
    upcrossingsBefore a b f N ω ≤ 1 := by
  sorry
