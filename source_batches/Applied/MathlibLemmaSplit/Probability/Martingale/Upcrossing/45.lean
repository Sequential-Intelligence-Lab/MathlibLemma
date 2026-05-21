import Mathlib

lemma upcrossingsBefore_additive_in_time
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N M : ℕ} {ω : Ω} (hab : a < b) :
    upcrossingsBefore a b f (N+M) ω ≥
      upcrossingsBefore a b f N ω + upcrossingsBefore a b f M (ω) := by
  sorry
