import Mathlib

lemma Real.log_factorial_le (n : ℕ) :
    Real.log (Nat.factorial n : ℝ) ≤ ∑ k in Finset.range n.succ, Real.log (k + 1 : ℝ) := by
  sorry
