import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_mul_pow {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (n : ℕ) :
    (x ^ (y * n)) = (x ^ y) ^ n := by
  have h_main : x ^ (y * n) = (x ^ y) ^ n := by
    by_cases hx0 : x = 0
    · -- Case x = 0
      subst hx0
      by_cases hn : n = 0
      · -- Subcase n = 0
        subst hn
        simp
        <;>
        (try simp_all [pow_zero]) <;>
        (try norm_num) <;>
        (try ring_nf) <;>
        (try field_simp) <;>
        (try simp_all [Real.zero_rpow]) <;>
        (try linarith)
      · -- Subcase n ≠ 0
        have hn' : n ≠ 0 := hn
        by_cases hy : y = 0
        · -- Subsubcase y = 0
          have h₁ : (0 : ℝ) ^ (y * n) = 1 := by
            have h₂ : y * n = 0 := by
              rw [hy]
              simp
            rw [h₂]
            norm_num
          have h₂ : ((0 : ℝ) ^ y) ^ n = 1 := by
            have h₃ : (0 : ℝ) ^ y = 1 := by
              rw [hy]
              norm_num
            rw [h₃]
            simp [hn']
          linarith
        · -- Subsubcase y ≠ 0
          have h₁ : (0 : ℝ) ^ (y * n) = 0 := by
            by_cases h : y * n = 0
            · exfalso
              have h₂ : y = 0 := by
                have h₃ : (n : ℝ) ≠ 0 := by
                  norm_cast
                  <;> omega
                have h₄ : y * n = 0 := h
                have h₅ : y = 0 := by
                  apply mul_left_cancel₀ (show (n : ℝ) ≠ 0 by exact_mod_cast (by omega))
                  nlinarith
                exact h₅
              contradiction
            · -- y * n ≠ 0
              have h₂ : (y * n : ℝ) ≠ 0 := by exact_mod_cast h
              have h₃ : (0 : ℝ) ^ (y * n : ℝ) = 0 := by
                -- Since y * n ≠ 0, 0^(y * n) = 0
                by_cases h₄ : (y * n : ℝ) > 0
                · -- Case: y * n > 0
                  have h₅ : (0 : ℝ) ^ (y * n : ℝ) = 0 := by
                    -- Use the property of real powers for 0
                    simp [Real.zero_rpow, h₄.ne']
                  exact h₅
                · -- Case: y * n < 0
                  have h₅ : (y * n : ℝ) < 0 := by
                    by_contra h₆
                    have h₇ : (y * n : ℝ) ≥ 0 := by linarith
                    have h₈ : (y * n : ℝ) ≠ 0 := h₂
                    have h₉ : (y * n : ℝ) > 0 := by
                      contrapose! h₈
                      linarith
                    linarith
                  have h₆ : (0 : ℝ) ^ (y * n : ℝ) = 0 := by
                    -- Use the property of real powers for 0
                    simp [Real.zero_rpow, h₅.ne]
                  exact h₆
              exact h₃
          have h₂ : ((0 : ℝ) ^ y) ^ n = 0 := by
            have h₃ : (0 : ℝ) ^ y = 0 := by
              by_cases h₄ : y > 0
              · -- Case: y > 0
                have h₅ : (0 : ℝ) ^ y = 0 := by
                  -- Use the property of real powers for 0
                  simp [Real.zero_rpow, h₄.ne']
                exact h₅
              · -- Case: y ≤ 0
                have h₅ : y < 0 := by
                  cases' lt_or_eq_of_le (le_of_not_gt h₄) with h₆ h₆
                  · exact h₆
                  · exfalso
                    apply hy
                    linarith
                have h₆ : (0 : ℝ) ^ y = 0 := by
                  -- Use the property of real powers for 0
                  simp [Real.zero_rpow, h₅.ne]
                exact h₆
            have h₄ : ((0 : ℝ) ^ y : ℝ) = 0 := by exact h₃
            have h₅ : ((0 : ℝ) ^ y : ℝ) ^ n = 0 := by
              rw [h₄]
              have h₆ : (0 : ℝ) ^ n = 0 := by
                cases n with
                | zero =>
                  simp_all
                | succ n =>
                  simp [pow_succ]
                  <;> simp_all
                  <;> norm_num
                  <;> linarith
              simp_all
            exact h₅
          linarith
    · -- Case x > 0
      have hx' : 0 < x := by
        contrapose! hx0
        linarith
      -- Use the property of real powers for positive x
      have h₁ : (x : ℝ) ^ (y * n : ℝ) = (x : ℝ) ^ (n * y : ℝ) := by
        rw [mul_comm]
        <;> simp [mul_comm]
        <;> ring_nf
      have h₂ : (x : ℝ) ^ (n * y : ℝ) = ((x : ℝ) ^ y) ^ n := by
        -- Prove by induction on n that (x^y)^n = x^(n*y)
        have h₃ : ∀ (n : ℕ), (x : ℝ) ^ (n * y : ℝ) = ((x : ℝ) ^ y) ^ n := by
          intro n
          induction n with
          | zero =>
            -- Base case: n = 0
            simp
          | succ n ih =>
            -- Inductive step: assume the statement holds for n, prove for n + 1
            have h₄ : (x : ℝ) ^ ((n + 1 : ℕ) * y : ℝ) = (x : ℝ) ^ (n * y + y : ℝ) := by
              norm_cast
              <;> ring_nf
              <;> simp [add_mul, mul_add, mul_comm, mul_left_comm]
              <;> ring_nf
            rw [h₄]
            have h₅ : (x : ℝ) ^ (n * y + y : ℝ) = (x : ℝ) ^ (n * y : ℝ) * (x : ℝ) ^ (y : ℝ) := by
              rw [Real.rpow_add (by positivity)]
              <;> ring_nf
            rw [h₅]
            have h₆ : ((x : ℝ) ^ y) ^ (n + 1 : ℕ) = ((x : ℝ) ^ y) ^ n * (x : ℝ) ^ y := by
              simp [pow_succ]
              <;> ring_nf
            rw [h₆]
            rw [ih]
            <;> ring_nf
            <;> simp [pow_succ]
            <;> field_simp [hx']
            <;> ring_nf
        -- Apply the general statement to the specific n
        have h₄ := h₃ n
        simpa using h₄
      calc
        x ^ (y * n) = (x : ℝ) ^ (y * n : ℝ) := by
          norm_cast
          <;> simp [mul_comm]
          <;> ring_nf
        _ = (x : ℝ) ^ (n * y : ℝ) := by
          rw [h₁]
          <;> ring_nf
        _ = ((x : ℝ) ^ y) ^ n := by
          rw [h₂]
          <;> ring_nf
        _ = (x ^ y) ^ n := by
          norm_cast
          <;> simp [mul_comm]
          <;> ring_nf
  exact h_main