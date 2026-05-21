import Mathlib

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  -- Compute the difference between the right and left side
  have hdiff : (a + 1) ^ 2 - (a * 2 + 1) = a ^ 2 := by
    ring
  -- Squares are always nonnegative
  have hpow : 0 ≤ a ^ 2 := by
    have := pow_two_nonneg a
    simpa using this
  -- Thus the difference is nonnegative
  have h0 : 0 ≤ (a + 1) ^ 2 - (a * 2 + 1) := by
    simpa [hdiff] using hpow
  -- Convert nonnegativity of the difference into the desired inequality
  exact (sub_nonneg).1 h0
