import Mathlib

lemma LinearMap.trace_comp_lie
    {R : Type*} [CommRing R]
    {L : Type*} [LieRing L] [LieAlgebra R L]
    [FiniteDimensional R L] :
    LinearMap.trace R L (LieAlgebra.toEndomorphism R) = 0 := by
  sorry
