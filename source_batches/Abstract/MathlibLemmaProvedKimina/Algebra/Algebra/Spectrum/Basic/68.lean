import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem spectrum.eq_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A} :
    spectrum R a = spectrum R b ↔
      ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := by
  constructor
  · -- Assume spectrum R a = spectrum R b, prove ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b)
    intro h_eq
    intro r
    have h1 : (r ∈ spectrum R a) ↔ (r ∈ spectrum R b) := by
      rw [h_eq]
    have h2 : r ∈ spectrum R a ↔ ¬ IsUnit (algebraMap R A r - a) := by
      simp only [spectrum, Set.mem_setOf_eq, resolventSet, Set.mem_compl_iff]
    have h3 : r ∈ spectrum R b ↔ ¬ IsUnit (algebraMap R A r - b) := by
      simp only [spectrum, Set.mem_setOf_eq, resolventSet, Set.mem_compl_iff]
    rw [h2, h3] at h1
    have h4 : IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := by
      have h5 : ¬ IsUnit (algebraMap R A r - a) ↔ ¬ IsUnit (algebraMap R A r - b) := h1
      tauto
    tauto
  · -- Assume ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b), prove spectrum R a = spectrum R b
    intro h
    ext r
    have h1 : r ∈ spectrum R a ↔ r ∈ spectrum R b := by
      have h2 : r ∈ spectrum R a ↔ ¬ IsUnit (algebraMap R A r - a) := by
        simp only [spectrum, Set.mem_setOf_eq, resolventSet, Set.mem_compl_iff]
      have h3 : r ∈ spectrum R b ↔ ¬ IsUnit (algebraMap R A r - b) := by
        simp only [spectrum, Set.mem_setOf_eq, resolventSet, Set.mem_compl_iff]
      have h4 : IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := by
        apply h
      have h5 : ¬ IsUnit (algebraMap R A r - a) ↔ ¬ IsUnit (algebraMap R A r - b) := by
        tauto
      rw [h2, h3]
      tauto
    tauto