import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open LinearMap

lemma LinearMap.trace_smul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    trace R M (r • f) = r * trace R M f := by
  simp [trace]
  <;> aesop
  <;> try { 
    ext
    all_goals try { 
      simp_all [Finset.mul_sum]
    }
  }
