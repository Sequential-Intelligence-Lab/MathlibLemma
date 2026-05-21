import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_eq_singleton_of_mem_fixedPoints [Monoid M] [MulAction M α] {a : α}
    (h : a ∈ MulAction.fixedPoints M α) :
    MulAction.orbit M a = {a} := by
  have h1 : ∀ m : M, m • a = a := by
    have h2 : a ∈ MulAction.fixedPoints M α := h
    simp [MulAction.mem_fixedPoints] at h2 ⊢
    all_goals try tauto
  ext x
  simp only [Set.mem_setOf_eq, Set.mem_singleton_iff]
  constructor
  · -- Assume x ∈ orbit M a, prove x = a
    rintro ⟨m, hm⟩
    have hm1 : m • a = a := h1 m
    have hm2 : m • a = x := by
      simpa using hm
    have hx : x = a := by
      rw [hm1] at hm2
      all_goals tauto
    tauto
  · -- Assume x = a, prove x ∈ orbit M a
    intro hx
    rw [hx]
    refine ⟨1, ?_⟩
    simp