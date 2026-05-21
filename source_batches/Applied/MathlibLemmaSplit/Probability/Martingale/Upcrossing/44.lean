import Mathlib

lemma upcrossingsBefore_eq_zero_of_never_below
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω}
    (h : ∀ n ≤ N, b ≤ f n ω) :
    upcrossingsBefore a b f N ω = 0 := by
  sorry
