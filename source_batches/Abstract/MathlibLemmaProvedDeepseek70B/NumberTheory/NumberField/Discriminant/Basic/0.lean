import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma discr_rat : (NumberField.discr ℚ) = (1 : ℤ) := by
  -- Use the definition of the discriminant for the rational numbers.
  rw [NumberField.discr]
  -- Simplify the expression using the fact that the discriminant of ℚ is 1.
  <;> simp
  -- Normalize the numerical values to confirm the result.
  <;> norm_num
  -- Use reflexivity to confirm the equality.
  <;> rfl