import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.eq_empty_iff_isUnit_subsingleton
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = ∅ ↔ (∀ r : R, IsUnit (algebraMap R A r - a)) := by
  have h1 : spectrum R a = { r : R | ¬ IsUnit (algebraMap R A r - a) } := by
    rw [spectrum]
    ext r
    simp only [resolventSet, Set.mem_setOf_eq, Set.mem_compl_iff]
  rw [h1]
  simp [Set.eq_empty_iff_forall_notMem, Set.mem_setOf_eq]
  <;> try { aesop }