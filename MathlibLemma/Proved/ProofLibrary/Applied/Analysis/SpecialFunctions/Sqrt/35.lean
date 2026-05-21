import Mathlib

lemma sqrt_induction_ineq {a b : ℝ} (h0 : 0 ≤ a) (h1 : 0 ≤ b) :
    √(a + b) ≤ √a + √b := by
  -- Nonnegativity of both sides
  have h_sum_nonneg : 0 ≤ a + b := add_nonneg h0 h1
  have hL_nonneg : 0 ≤ √(a + b) := Real.sqrt_nonneg (a + b)
  have hR_nonneg : 0 ≤ √a + √b :=
    add_nonneg (Real.sqrt_nonneg a) (Real.sqrt_nonneg b)

  -- Step 1: inequality on squares
  have h_sq : (√(a + b))^2 ≤ (√a + √b)^2 := by
    -- Identify (√(a + b))^2 with a + b
    have h_sq_left : (√(a + b))^2 = a + b := by
      simpa using Real.sq_sqrt h_sum_nonneg

    -- Express a + b as sums of squares of √a and √b
    have ha_sq : (√a)^2 = a := by simpa using Real.sq_sqrt h0
    have hb_sq : (√b)^2 = b := by simpa using Real.sq_sqrt h1
    have hab_sq : a + b = (√a)^2 + (√b)^2 := by
      simpa [ha_sq, hb_sq, add_comm, add_left_comm, add_assoc]

    -- Cross term is nonnegative
    have h_cross_nonneg : 0 ≤ 2 * (√a * √b) := by
      have h_mul_nonneg : 0 ≤ √a * √b :=
        mul_nonneg (Real.sqrt_nonneg a) (Real.sqrt_nonneg b)
      have h_two_nonneg : (0 : ℝ) ≤ 2 := by norm_num
      exact mul_nonneg h_two_nonneg h_mul_nonneg

    -- Add the nonnegative cross term to the sum of squares
    have h_le_with_cross :
        (√a)^2 + (√b)^2 ≤ (√a)^2 + (√b)^2 + 2 * (√a * √b) := by
      have := add_le_add_left h_cross_nonneg ((√a)^2 + (√b)^2)
      -- now: (√a)^2 + (√b)^2 + 0 ≤ (√a)^2 + (√b)^2 + 2 * (√a * √b)
      simpa [zero_add, add_assoc, add_left_comm, add_comm] using this

    -- Use the above to get a + b ≤ (√a)^2 + (√b)^2 + 2 * √a * √b
    have h_main_sq : a + b ≤ (√a)^2 + (√b)^2 + 2 * (√a * √b) := by
      simpa [hab_sq] using h_le_with_cross

    -- Expand (√a + √b)^2 to the same form
    have h_expand :
        (√a + √b)^2 = (√a)^2 + (√b)^2 + 2 * (√a * √b) := by
      ring

    have h_expand_symm :
        (√a)^2 + (√b)^2 + 2 * (√a * √b) = (√a + √b)^2 := by
      simpa [mul_comm, mul_left_comm, mul_assoc,
            add_comm, add_left_comm, add_assoc] using h_expand.symm

    -- Now obtain a + b ≤ (√a + √b)^2
    have h_sq_rhs : a + b ≤ (√a + √b)^2 := by
      simpa [h_expand_symm] using h_main_sq

    -- Transfer to squared expressions of the original sides
    simpa [h_sq_left] using h_sq_rhs

  -- Step 2: from squares back to the original inequality
  have h_abs : |√(a + b)| ≤ |√a + √b| := (sq_le_sq).1 h_sq

  -- Step 3: remove absolute values using nonnegativity
  have h_absL : |√(a + b)| = √(a + b) :=
    abs_of_nonneg hL_nonneg
  have h_absR : |√a + √b| = √a + √b :=
    abs_of_nonneg hR_nonneg

  simpa [h_absL, h_absR] using h_abs
