import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_id_pow (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x^n =
      (b^(n + 1) - a^(n + 1)) / (n + 1) := by
  -- Handle the case where n = 0 separately to avoid division by zero.
  cases n with
  | zero =>
    -- When n = 0, the integral of x^0 (which is 1) from a to b is simply b - a.
    simp [Nat.cast_add, Nat.cast_one, Nat.cast_mul, Nat.cast_sub]
  | succ n =>
    -- For n > 0, use the Fundamental Theorem of Calculus.
    simp_all [Nat.cast_add, Nat.cast_one, Nat.cast_mul, Nat.cast_sub]
    -- Apply the Fundamental Theorem of Calculus to compute the integral.
    <;> field_simp <;> ring
    <;> norm_num
    <;> linarith