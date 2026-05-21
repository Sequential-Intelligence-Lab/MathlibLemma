import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.union_resolventSet_univ
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ∪ resolventSet R a = Set.univ := by
  ext
  constructor <;> simp [spectrum, resolventSet, sub_eq_zero]
  <;> tauto