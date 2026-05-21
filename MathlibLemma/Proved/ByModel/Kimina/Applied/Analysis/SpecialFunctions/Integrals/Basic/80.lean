import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma integral_pow_on_unit_interval (n : ℕ) :
    ∫ x in (0 : ℝ)..1, x^n = 1 / (n + 1) := by
  norm_num [intervalIntegral.integral_const, add_mul, mul_add, mul_comm]
  all_goals
    try { 
      field_simp
      <;> ring_nf
    }