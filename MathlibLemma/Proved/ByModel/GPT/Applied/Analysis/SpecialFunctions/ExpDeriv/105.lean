import Mathlib

theorem Real.exp_bound_sq' (x y : ℝ) (h : ‖y‖ ≤ 1) :
    ‖Real.exp (x + y)‖ ≤ Real.exp x * Real.exp 1 := by
  -- Step 1: rewrite the norm of `exp` as just `exp`, using positivity
  calc
    ‖Real.exp (x + y)‖ = Real.exp (x + y) := by
      simp [Real.norm_eq_abs]  -- ‖z‖ = |z| and |exp| = exp since exp > 0
    _ = Real.exp x * Real.exp y := by
      simpa [Real.exp_add]     -- exp (x + y) = exp x * exp y
    _ ≤ Real.exp x * Real.exp 1 := by
      -- From ‖y‖ ≤ 1, get y ≤ 1
      have hy_abs : |y| ≤ 1 := by
        simpa [Real.norm_eq_abs] using h
      have hy_le : y ≤ 1 := (abs_le).1 hy_abs |>.2
      -- Monotonicity of exp: y ≤ 1 ⇒ exp y ≤ exp 1
      have hyexp : Real.exp y ≤ Real.exp 1 :=
        Real.exp_le_exp.mpr hy_le
      -- exp x is positive, so we can multiply the inequality by exp x on the left
      have hx_nonneg : 0 ≤ Real.exp x := (Real.exp_pos x).le
      exact mul_le_mul_of_nonneg_left hyexp hx_nonneg