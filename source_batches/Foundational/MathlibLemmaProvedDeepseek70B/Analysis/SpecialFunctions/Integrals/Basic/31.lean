import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_cos_sq_add_sin_sq (a b : ℝ) :
    ∫ x in a..b, (Real.cos x ^ 2 + Real.sin x ^ 2) = b - a := by
  -- Apply the Pythagorean identity to simplify the integrand
  have h1 : ∀ x : ℝ, Real.cos x ^ 2 + Real.sin x ^ 2 = 1 := fun x => by
    rw [Real.cos_sq_add_sin_sq]
  -- Substitute the identity into the integral
  simp_all only [h1, one_pow, Nat.cast_one, add_zero, zero_add, mul_one]
  -- Integrate the constant function 1 over the interval [a, b]
  norm_num
  <;> simp_all [Integrate.one]
  <;> norm_num
  <;> linarith