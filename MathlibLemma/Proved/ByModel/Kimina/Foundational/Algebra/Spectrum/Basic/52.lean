import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma resolventSet.eq_empty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = ∅ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  have h2 : resolventSet R a = ∅ ↔ ∀ r : R, r ∉ resolventSet R a := by
    simp [Set.eq_empty_iff_forall_not_mem]
  rw [h2]
  constructor
  · -- Assume `resolventSet R a = ∅`, need to show `∀ r : R, ¬ IsUnit (algebraMap R A r - a)`.
    intro h
    intro r
    have hr : r ∉ resolventSet R a := h r
    simp [resolventSet, Set.mem_setOf_eq] at hr ⊢
    all_goals try tauto
  · -- Assume `∀ r : R, ¬ IsUnit (algebraMap R A r - a)`, need to show `resolventSet R a = ∅`.
    intro h
    intro r
    have hr : ¬ IsUnit (algebraMap R A r - a) := h r
    simp [resolventSet, Set.mem_setOf_eq] at *
    all_goals try tauto