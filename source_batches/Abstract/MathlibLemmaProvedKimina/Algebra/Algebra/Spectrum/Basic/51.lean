import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = Set.univ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  constructor
  · -- Assume spectrum R a = Set.univ, prove ∀ r : R, ¬ IsUnit (algebraMap R A r - a)
    intro h
    intro r
    have h1 : r ∈ spectrum R a := by
      rw [h]
      simp
    rw [spectrum.mem_iff] at h1
    exact h1
  · -- Assume ∀ r : R, ¬ IsUnit (algebraMap R A r - a), prove spectrum R a = Set.univ
    intro h
    ext r
    have h2 : r ∈ spectrum R a := by
      rw [spectrum.mem_iff]
      exact h r
    simp [h2]