import Mathlib

lemma LinearMap.trace_mul_eq_trace_mul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M) :
    LinearMap.trace R M (f * g) = LinearMap.trace R M (g * f) := by
  sorry
