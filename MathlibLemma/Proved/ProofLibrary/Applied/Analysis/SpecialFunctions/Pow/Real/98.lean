import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_even_abs (x : ℝ) (n : ℕ) :
    x ^ (2 * n : ℝ) = |x| ^ (2 * n : ℝ) := by
  cases' abs_cases x with hx hx
  · -- Case where x ≥ 0, so |x| = x
    have h3 : |x| = x := by linarith [hx]
    rw [h3]
  · -- Case where x < 0, so |x| = -x
    have h3 : |x| = -x := by linarith [hx]
    rw [h3]
    have h4 : x < (0 : ℝ) := by linarith [hx]
    have h5 : -x > (0 : ℝ) := by linarith [hx]
    have h6 : x ^ (2 * n : ℝ) = (-x) ^ (2 * n : ℝ) := by
      have h18 : (x : ℝ) ^ (2 * n : ℝ) = (x : ℝ) ^ (2 * n : ℕ) := by
        norm_cast
      have h19 : ((-x) : ℝ) ^ (2 * n : ℝ) = ((-x) : ℝ) ^ (2 * n : ℕ) := by
        norm_cast
      rw [h18, h19]
      have h20 : (x : ℝ) ≤ 0 := by linarith
      have h21 : (2 * n : ℕ) % 2 = 0 := by
        omega
      have h22 : (x : ℝ) ^ (2 * n : ℕ) = ((-x) : ℝ) ^ (2 * n : ℕ) := by
        have h21 : ∀ (k : ℕ), (x : ℝ) ^ (2 * k : ℕ) = ((-x) : ℝ) ^ (2 * k : ℕ) := by
          intro k
          induction k with
          | zero =>
            norm_num
          | succ k ih =>
            simp [pow_succ, pow_mul] at ih ⊢
            all_goals nlinarith [sq_nonneg (x : ℝ), sq_nonneg ((-x) : ℝ), sq_nonneg (x + x : ℝ)]
        specialize h21 n
        simpa using h21
      exact h22
    linarith
