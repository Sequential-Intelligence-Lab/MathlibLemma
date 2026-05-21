import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_id_pow (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x^n =
      (b^(n + 1) - a^(n + 1)) / (n + 1) := by
  have h_main : ∫ x in a..b, x ^ n = (b ^ (n + 1) - a ^ (n + 1)) / (n + 1) := by
    -- Use the known lemma for the integral of x^n over an interval
    rw [integral_pow]
    <;> norm_num
    <;> field_simp [Nat.cast_add_one_ne_zero]
    <;> ring
    <;> norm_num
  
  -- The main result follows directly from the established fact
  exact h_main