import Mathlib

lemma upcrossingsBefore_bounded_by_oscillation
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    {N : ℕ} {ω : Ω} (hab : a < b) :
    (b - a) * upcrossingsBefore a b f N ω ≤
      (Real.sup {f n ω | n ≤ N} -
       Real.inf {f n ω | n ≤ N}) := by
  sorry
