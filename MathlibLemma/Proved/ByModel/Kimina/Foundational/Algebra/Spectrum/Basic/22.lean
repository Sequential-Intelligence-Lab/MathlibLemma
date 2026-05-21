import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.preimage_resolventSet_eq
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    (fun r : R => algebraMap R A r - a) ⁻¹' {x | IsUnit x} = resolventSet R a := by
  ext r
  simp only [Set.mem_preimage, Set.mem_setOf_eq, resolventSet, Set.mem_setOf_eq]
  all_goals tauto