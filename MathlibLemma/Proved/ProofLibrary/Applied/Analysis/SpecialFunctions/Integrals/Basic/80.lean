import Mathlib

lemma integral_pow_on_unit_interval (n : ℕ) :
    ∫ x in (0 : ℝ)..1, x^n = 1 / (n + 1) := by
  -- Use the general formula for the integral of x^n over [a, b]
  have h := integral_pow (a := (0 : ℝ)) (b := 1) n
  -- h : ∫ x in (0 : ℝ)..1, x ^ n = (1 ^ (n + 1) - 0 ^ (n + 1)) / (n + 1)
  -- Now simplify the right-hand side
  simpa using h
