import Mathlib

lemma LinearMap.trace_nilpotent_isRoot_charpoly
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (hf : IsNilpotent f) :
    Polynomial.IsRoot (LinearMap.charpoly f) 0 := by
  sorry
