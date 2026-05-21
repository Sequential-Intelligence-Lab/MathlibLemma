import Mathlib

-- The original statement is *false*, as shown by the following counterexample.
example :
    ¬ (0 ≤ (-1 : ℝ) ^ (1 : ℝ) ↔
       (-1 : ℝ) ≠ 0 ∨ (1 : ℝ) = 0 ∨ 0 ≤ (-1 : ℝ)) := by
  -- Compute the left-hand side: (-1 : ℝ) ^ 1 = -1, so 0 ≤ -1 is false.
  have hL : ¬ (0 ≤ (-1 : ℝ) ^ (1 : ℝ)) := by
    -- `(-1 : ℝ) ^ 1 = -1`
    have : (-1 : ℝ) ^ (1 : ℝ) = -1 := by
      -- use the fact that rpow with exponent 1 is identity
      -- for all real x: x ^ (1 : ℝ) = x
      simpa using (Real.rpow_one (-1 : ℝ))
    -- Now reduce `0 ≤ (-1 : ℝ) ^ 1` to `0 ≤ -1`
    simpa [this] using (show ¬ (0 ≤ (-1 : ℝ)) from by
      -- 0 ≤ -1 is clearly false
      linarith)

  -- Compute the right-hand side: the disjunction is true because (-1) ≠ 0.
  have hR : ((-1 : ℝ) ≠ 0 ∨ (1 : ℝ) = 0 ∨ 0 ≤ (-1 : ℝ)) := by
    left
    norm_num

  -- Now show the equivalence cannot hold.
  intro hEquiv
  -- From the equivalence and `hR : RHS`, we get `0 ≤ (-1 : ℝ) ^ 1`.
  have : 0 ≤ (-1 : ℝ) ^ (1 : ℝ) := (hEquiv.mpr hR)
  -- But this contradicts `hL`.
  exact hL this
