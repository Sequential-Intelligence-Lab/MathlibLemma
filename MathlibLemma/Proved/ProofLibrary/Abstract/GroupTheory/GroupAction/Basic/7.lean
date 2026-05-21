import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.mem_fixedPoints_iff_smul_eq_self' [Monoid M] [MulAction M α] {a : α} :
    a ∈ MulAction.fixedPoints M α ↔
      ∀ g : M, g • a = a := by
  have h_main : a ∈ MulAction.fixedPoints M α ↔ ∀ g : M, g • a = a := by
    simp only [MulAction.mem_fixedPoints, Set.mem_setOf_eq]
    <;>
    tauto
  
  exact h_main
