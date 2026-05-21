import Mathlib

lemma gronwallBound_nonexpansive_in_δ
    {δ₁ δ₂ K ε x : ℝ} :
    |gronwallBound δ₁ K ε x - gronwallBound δ₂ K ε x|
      ≤ |δ₁ - δ₂| * Real.exp (|K| * |x|) := by
  -- case split on K = 0
  by_cases hK : K = 0
  · -- Case K = 0
    -- Simplify gronwallBound when K = 0
    have hdiff :
        δ₁ + ε * x - (δ₂ + ε * x) = δ₁ - δ₂ := by
      ring_nf
    -- Now simplify both sides of the goal
    simp [gronwallBound, hK, hdiff]
  · -- Case K ≠ 0
    -- Algebraic simplification of the difference inside the absolute value
    have hdiff :
        δ₁ * Real.exp (K * x) + ε / K * (Real.exp (K * x) - 1) -
          (δ₂ * Real.exp (K * x) + ε / K * (Real.exp (K * x) - 1))
          = (δ₁ - δ₂) * Real.exp (K * x) := by
      ring_nf
    -- Bound K * x by |K| * |x|
    have hKx_le : K * x ≤ |K| * |x| := by
      have h := le_abs_self (K * x)
      -- |K * x| = |K| * |x|
      simpa [abs_mul, mul_comm] using h
    -- Monotonicity of exp
    have h_exp_le : Real.exp (K * x) ≤ Real.exp (|K| * |x|) :=
      Real.exp_le_exp.mpr hKx_le
    -- Nonnegativity of exp
    have h_nonneg : 0 ≤ Real.exp (K * x) :=
      (Real.exp_pos _).le
    -- Turn |(δ₁ - δ₂) * exp(Kx)| into |δ₁ - δ₂| * exp(Kx)
    have h_abs :
        |(δ₁ - δ₂) * Real.exp (K * x)|
          = |δ₁ - δ₂| * Real.exp (K * x) := by
      have : |Real.exp (K * x)| = Real.exp (K * x) :=
        abs_of_nonneg h_nonneg
      simpa [abs_mul, this, mul_comm, mul_left_comm, mul_assoc]
    -- Multiply the exp inequality by |δ₁ - δ₂| ≥ 0
    have h_mult :
        |δ₁ - δ₂| * Real.exp (K * x)
          ≤ |δ₁ - δ₂| * Real.exp (|K| * |x|) :=
      mul_le_mul_of_nonneg_left h_exp_le (abs_nonneg _)
    -- Combine the two inequalities
    have h_final :
        |(δ₁ - δ₂) * Real.exp (K * x)|
          ≤ |δ₁ - δ₂| * Real.exp (|K| * |x|) :=
      (le_of_eq h_abs).trans h_mult
    -- Rewrite the original expressions for gronwallBound and conclude
    simpa [gronwallBound, hK, hdiff] using h_final
