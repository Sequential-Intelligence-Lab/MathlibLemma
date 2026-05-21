import Mathlib

lemma Real.log_le_log_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x ≤ y) (hx₀ : x ≠ 0) (hy₀ : y ≠ 0) :
    Real.log x ≤ Real.log y := by
  -- First, upgrade nonneg and nonzero to strictly positive
  have hxpos : 0 < x := lt_of_le_of_ne hx (Ne.symm hx₀)
  have hypos : 0 < y := lt_of_le_of_ne hy (Ne.symm hy₀)

  -- Membership in the domain where log is strictly monotone
  have hx_mem : x ∈ Set.Ioi (0 : ℝ) := hxpos
  have hy_mem : y ∈ Set.Ioi (0 : ℝ) := hypos

  -- Split on equality vs strict inequality
  by_cases hxy_eq : x = y
  · -- If x = y, the statement is trivial
    simpa [hxy_eq]
  · -- If x ≠ y, combine x ≤ y and x ≠ y to get x < y
    have hlt : x < y := lt_of_le_of_ne hxy hxy_eq
    -- Apply strict monotonicity of log on (0, ∞)
    have hloglt : Real.log x < Real.log y :=
      Real.strictMonoOn_log hx_mem hy_mem hlt
    exact le_of_lt hloglt
