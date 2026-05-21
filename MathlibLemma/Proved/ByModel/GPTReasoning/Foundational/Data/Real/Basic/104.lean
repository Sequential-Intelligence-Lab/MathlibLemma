import Mathlib

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  -- Rearrange the left side to `2 * a + 1` for easier algebra.
  calc
    a * 2 + 1
        = 2 * a + 1 := by ring
    _ ≤ a ^ 2 + 2 * a + 1 := by
          -- It suffices to use nonnegativity of the square `a ^ 2`.
          have hsq : 0 ≤ a ^ 2 := sq_nonneg a
          linarith
    _ = (a + 1) ^ 2 := by ring