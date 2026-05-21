import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_real_mul_self_nonneg {x : ℝ} (hx : 0 ≤ x) :
    Real.sqrt (x * x) = x := by
  -- Use the property of square roots that states sqrt(x^2) = |x|
  rw [Real.sqrt_eq_iff_mul_self_eq] <;> nlinarith
  -- The above line applies the theorem that sqrt(x^2) = |x| and solves the resulting equations using arithmetic
  <;> nlinarith
  <;> nlinarith
  <;> nlinarith