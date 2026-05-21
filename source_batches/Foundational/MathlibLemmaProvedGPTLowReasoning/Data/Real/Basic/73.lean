import Mathlib

lemma Real.eq_of_pow_two_eq {x y : ℝ} (h : x ^ 2 = y ^ 2) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x = y := by
  -- From equality of squares, we get either x = y or x = -y
  have hxy : x = y ∨ x = -y :=
    (sq_eq_sq_iff_eq_or_eq_neg).mp h
  rcases hxy with hxy | hxy
  · -- Case x = y
    exact hxy
  · -- Case x = -y
    -- From x = -y and 0 ≤ x, deduce 0 ≤ -y
    have h0_le_neg_y : 0 ≤ -y := by
      simpa [hxy] using hx
    -- Convert 0 ≤ -y to y ≤ 0
    have hy_le_0 : y ≤ 0 := (neg_nonneg).1 h0_le_neg_y
    -- Combine with 0 ≤ y to get y = 0
    have hy0 : y = 0 := le_antisymm hy_le_0 hy
    -- Then x = 0 as well
    have hx0 : x = 0 := by simpa [hxy, hy0]
    -- Conclude x = y
    simpa [hx0, hy0]