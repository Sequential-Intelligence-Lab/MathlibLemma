import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.preimage_resolventSet_eq
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    (fun r : R => algebraMap R A r - a) ⁻¹' {x | IsUnit x} = resolventSet R a := by
  have h_main : (fun r : R => algebraMap R A r - a) ⁻¹' {x | IsUnit x} = resolventSet R a := by
    ext r
    simp [resolventSet, Set.mem_preimage]
    <;>
    aesop
  
  exact h_main