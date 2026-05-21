import Mathlib

lemma upcrossingsBefore_eq_card_strictCrossings
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω} (hab : a < b) :
    upcrossingsBefore a b f N ω =
      Nat.card {n | n < N ∧ f n ω ≤ a ∧ b ≤ f (n+1) ω} := by
  sorry
