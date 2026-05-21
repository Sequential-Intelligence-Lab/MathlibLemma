import Mathlib

lemma sqrt_pow (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    √(x ^ (2 * n)) = x ^ n := by
  calc
    √(x ^ (2 * n)) = √(x ^ (n * 2)) := by
      -- rewrite 2 * n as n * 2
      simp [mul_comm]
    _ = √((x ^ n) ^ 2) := by
      -- rewrite x^(n*2) as (x^n)^2
      simp [pow_mul]
    _ = |x ^ n| := Real.sqrt_sq_eq_abs _
    _ = x ^ n := by
      -- since x ≥ 0, we have x^n ≥ 0, so |x^n| = x^n
      have hxpow : 0 ≤ x ^ n := pow_nonneg hx _
      simpa [abs_of_nonneg hxpow]
