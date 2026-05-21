import Mathlib

lemma sqrt_pow (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    √(x ^ (2 * n)) = x ^ n := by
  -- x^n is nonnegative since x is nonnegative
  have hxn : 0 ≤ x ^ n := pow_nonneg hx _
  -- Rewrite x^(2*n) as (x^n)^2 and apply sqrt_sq
  calc
    √(x ^ (2 * n))
        = √((x ^ n) ^ 2) := by
            -- x ^ (2 * n) = x ^ (n * 2) = (x ^ n) ^ 2
            simpa [Nat.mul_comm, pow_mul]
    _   = x ^ n := Real.sqrt_sq hxn