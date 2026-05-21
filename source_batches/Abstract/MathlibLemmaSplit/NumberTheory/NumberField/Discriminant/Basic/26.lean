import Mathlib

/-- A comparison of Hermite bounds for two degrees. -/
lemma hermite_bound_mono_degree
    {n m : ℕ} (hnm : n ≤ m) :
    (n : ℝ) ^ (2 * n) / ((4 / Real.pi) ^ (2 * n) * (n.factorial : ℝ) ^ 2)
      ≤ (m : ℝ) ^ (2 * m) / ((4 / Real.pi) ^ (2 * m) * (m.factorial : ℝ) ^ 2) := by
  sorry
