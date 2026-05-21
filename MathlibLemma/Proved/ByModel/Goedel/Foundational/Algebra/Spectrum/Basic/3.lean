import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.eq_empty_iff_isUnit_subsingleton
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = ∅ ↔ (∀ r : R, IsUnit (algebraMap R A r - a)) := by
  have h_imp : spectrum R a = ∅ → (∀ r : R, IsUnit (algebraMap R A r - a)) := by
    intro h
    intro r
    by_contra h₁
    -- Assume that algebraMap R A r - a is not a unit
    have h₂ : r ∈ spectrum R a := by
      -- Then r is in the spectrum of a
      rw [spectrum]
      simp_all [Set.mem_setOf_eq]
      <;> aesop
    -- Since the spectrum is empty, r cannot be in it
    rw [h] at h₂
    simp at h₂
    <;> aesop
  
  have h_conv : (∀ r : R, IsUnit (algebraMap R A r - a)) → spectrum R a = ∅ := by
    intro h
    apply Set.eq_empty_of_forall_not_mem
    intro r hr
    -- If r is in the spectrum, then algebraMap R A r - a is not a unit
    have h₁ : ¬IsUnit (algebraMap R A r - a) := by
      simpa [spectrum] using hr
    -- But by assumption, algebraMap R A r - a is a unit
    have h₂ : IsUnit (algebraMap R A r - a) := h r
    -- Contradiction arises
    exact h₁ h₂
  
  have h_main : spectrum R a = ∅ ↔ (∀ r : R, IsUnit (algebraMap R A r - a)) := by
    constructor
    · -- Prove the forward direction: if spectrum R a = ∅, then ∀ r : R, IsUnit (algebraMap R A r - a)
      intro h
      exact h_imp h
    · -- Prove the backward direction: if ∀ r : R, IsUnit (algebraMap R A r - a), then spectrum R a = ∅
      intro h
      exact h_conv h
  
  exact h_main