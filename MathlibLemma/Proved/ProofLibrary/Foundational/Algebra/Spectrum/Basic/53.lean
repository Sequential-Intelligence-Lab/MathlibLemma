import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma resolventSet.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = Set.univ ↔ spectrum R a = ∅ := by
  have h_forward : resolventSet R a = Set.univ → spectrum R a = ∅ := by
    intro h
    have h₁ : ∀ (r : R), r ∉ spectrum R a := by
      intro r
      have h₂ : r ∈ resolventSet R a := by
        rw [h]
        exact Set.mem_univ r
      -- If r is in the resolvent set, then r is not in the spectrum
      simp only [resolventSet, spectrum, Set.mem_setOf_eq, Set.mem_compl_iff] at h₂ ⊢
      tauto
    -- Since no element is in the spectrum, it must be empty
    have h₂ : spectrum R a = ∅ := by
      apply Set.eq_empty_of_forall_not_mem
      intro x hx
      have h₃ : x ∉ spectrum R a := h₁ x
      exact h₃ hx
    exact h₂
  
  have h_backward : spectrum R a = ∅ → resolventSet R a = Set.univ := by
    intro h
    have h₁ : ∀ (r : R), r ∈ resolventSet R a := by
      intro r
      have h₂ : r ∉ spectrum R a := by
        rw [h]
        simp
      -- If r is not in the spectrum, then r is in the resolvent set
      simp only [resolventSet, spectrum, Set.mem_setOf_eq, Set.mem_compl_iff] at h₂ ⊢
      tauto
    -- Since every element is in the resolvent set, it must be the universal set
    have h₂ : resolventSet R a = Set.univ := by
      apply Set.eq_univ_of_forall
      intro x
      exact h₁ x
    exact h₂
  
  have h_main : resolventSet R a = Set.univ ↔ spectrum R a = ∅ := by
    constructor
    · -- Prove the forward direction: if resolventSet R a = Set.univ, then spectrum R a = ∅
      intro h
      exact h_forward h
    · -- Prove the backward direction: if spectrum R a = ∅, then resolventSet R a = Set.univ
      intro h
      exact h_backward h
  
  exact h_main
