import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.log_image_Ioi : Real.log '' Set.Ioi (0 : ℝ) = Set.univ := by 
  ext y
  simp only [Set.mem_image, Set.mem_setOf_eq, Set.mem_univ, iff_true]
  refine' ⟨Real.exp y, ?_, ?_⟩
  · -- Show that exp y ∈ Set.Ioi (0 : ℝ)
    have h1 : Real.exp y > (0 : ℝ) := Real.exp_pos y
    exact h1
  · -- Show that Real.log (exp y) = y
    rw [Real.log_exp]
