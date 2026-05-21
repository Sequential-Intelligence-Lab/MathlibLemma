import Mathlib

lemma LinearMap.trace_mul_scalar
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    LinearMap.trace R M (LinearMap.smulRight f r) =
      r * LinearMap.trace R M f := by
  sorry
