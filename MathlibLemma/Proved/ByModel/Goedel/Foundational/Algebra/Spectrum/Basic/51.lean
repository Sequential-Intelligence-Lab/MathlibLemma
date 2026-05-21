import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = Set.univ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  have h_main : spectrum R a = Set.univ ↔ ∀ (r : R), ¬ IsUnit (algebraMap R A r - a) := by
    constructor
    · -- Prove the forward direction: if spectrum R a = Set.univ, then ∀ (r : R), ¬ IsUnit (algebraMap R A r - a)
      intro h
      intro r
      have h₁ : r ∈ spectrum R a := by
        rw [h]
        exact Set.mem_univ r
      -- Since r is in the spectrum, ¬ IsUnit (algebraMap R A r - a)
      simpa [spectrum, Set.mem_setOf_eq] using h₁
    · -- Prove the reverse direction: if ∀ (r : R), ¬ IsUnit (algebraMap R A r - a), then spectrum R a = Set.univ
      intro h
      apply Set.eq_univ_of_forall
      intro r
      -- For any r : R, we need to show r ∈ spectrum R a
      have h₁ : ¬ IsUnit (algebraMap R A r - a) := h r
      -- By definition of spectrum, this means r ∈ spectrum R a
      simpa [spectrum, Set.mem_setOf_eq] using h₁
  exact h_main