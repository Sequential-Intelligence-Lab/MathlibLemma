import Mathlib

lemma LinearMap.trace_eq_coeff_charpoly
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      - Polynomial.coeff (LinearMap.charpoly f) 1 := by
  sorry
