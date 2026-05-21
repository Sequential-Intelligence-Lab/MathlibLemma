import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma resolventSet.eq_empty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = ∅ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  have h_main : resolventSet R a = ∅ ↔ ∀ (r : R), ¬ IsUnit (algebraMap R A r - a) := by
    constructor
    · -- Prove the forward direction: if resolventSet R a = ∅, then ∀ r : R, ¬ IsUnit (algebraMap R A r - a)
      intro h
      have h₁ : ∀ (r : R), r ∉ resolventSet R a := by
        rw [h]
        intro r
        exact Set.not_mem_empty r
      intro r
      have h₂ : r ∉ resolventSet R a := h₁ r
      -- Use the definition of resolventSet to convert r ∉ resolventSet R a to ¬ IsUnit (algebraMap R A r - a)
      simp only [resolventSet, Set.mem_setOf_eq] at h₂
      exact h₂
    · -- Prove the backward direction: if ∀ r : R, ¬ IsUnit (algebraMap R A r - a), then resolventSet R a = ∅
      intro h
      apply Set.eq_empty_of_forall_not_mem
      intro r hr
      -- Use the definition of resolventSet to convert hr : r ∈ resolventSet R a to IsUnit (algebraMap R A r - a)
      simp only [resolventSet, Set.mem_setOf_eq] at hr
      -- Derive a contradiction using the assumption h
      have h₁ : ¬ IsUnit (algebraMap R A r - a) := h r
      exact h₁ hr
  exact h_main