import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem integral_affine_id (a b c d : ℝ) :
    ∫ x in a..b, (c * x + d) = c * (b^2 - a^2) / 2 + d * (b - a) := by
  simp [intervalIntegral.integral_const, add_mul, mul_add, mul_comm c, mul_comm d]
  all_goals
    try { 
      norm_num [Finset.sum_range_succ, mul_add, add_mul]
      all_goals ring_nf
    }
  all_goals
    try { 
      convert intervalIntegral.integral_id
      all_goals ring_nf
    }
  all_goals
    try { 
      field_simp
      ring_nf
    }