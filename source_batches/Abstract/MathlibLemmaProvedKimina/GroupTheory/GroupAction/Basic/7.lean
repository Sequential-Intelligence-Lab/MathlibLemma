import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.mem_fixedPoints_iff_smul_eq_self' [Monoid M] [MulAction M α] {a : α} :
    a ∈ MulAction.fixedPoints M α ↔
      ∀ g : M, g • a = a := by
  apply Iff.intro
  · -- Assume a ∈ fixedPoints, prove ∀ g : M, g • a = a
    intro h
    simp [Set.mem_setOf_eq] at h ⊢
    all_goals try tauto
  · -- Assume ∀ g : M, g • a = a, prove a ∈ fixedPoints
    intro h
    simp [Set.mem_setOf_eq] at h ⊢
    all_goals try tauto