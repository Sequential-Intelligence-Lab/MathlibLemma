import Mathlib

lemma LinearMap.trace_eq_zero_of_isUnit_minpoly
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M)
    (h : IsUnit (Polynomial.aeval f (Polynomial.X : Polynomial R))) :
    LinearMap.trace R M f = 0 := by
  sorry
