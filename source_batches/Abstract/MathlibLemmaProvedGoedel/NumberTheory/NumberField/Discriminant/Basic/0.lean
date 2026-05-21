import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma discr_rat : (NumberField.discr ℚ) = (1 : ℤ) := by
  have h_main : (NumberField.discr ℚ) = (1 : ℤ) := by
    norm_num [NumberField.discr, Rat.cast_one]
    <;> rfl
  exact h_main