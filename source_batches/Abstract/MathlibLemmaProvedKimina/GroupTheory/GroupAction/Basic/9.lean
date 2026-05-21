import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_eq_singleton_iff [Monoid M] [MulAction M α] {a : α} :
    MulAction.orbit M a = {a} ↔ a ∈ MulAction.fixedPoints M α := by
  constructor
  · -- Assume `MulAction.orbit M a = {a}`, prove `a ∈ MulAction.fixedPoints M α`
    intro h
    have h1 : ∀ m : M, m • a = a := by
      intro m
      have h2 : m • a ∈ MulAction.orbit M a := by
        apply MulAction.mem_orbit
      rw [h] at h2
      simp at h2 ⊢
      all_goals try tauto
    simpa using h1
  · -- Assume `a ∈ MulAction.fixedPoints M α`, prove `MulAction.orbit M a = {a}`
    intro h
    ext x
    simp only [Set.mem_range, Set.mem_singleton_iff, MulAction.mem_orbit]
    constructor
    · -- Assume `x ∈ MulAction.orbit M a`, prove `x = a`
      intro hx
      rcases hx with ⟨m, hm⟩
      have h1 : m • a = a := by
        have h2 : a ∈ MulAction.fixedPoints M α := h
        simpa using h2 m
      have eq1 : m • a = x := by
        simpa using hm
      have eq2 : x = a := by
        calc
          x = m • a := by rw [eq1]
          _ = a := by rw [h1]
      exact_mod_cast eq2
    · -- Assume `x = a`, prove `x ∈ MulAction.orbit M a`
      intro hx
      rw [hx]
      refine ⟨1, ?_⟩
      simp