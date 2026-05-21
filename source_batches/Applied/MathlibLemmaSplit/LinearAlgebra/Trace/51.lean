import Mathlib

lemma LinearMap.trace_eq_zero_of_trace_mul_self_eq_zero
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M)
    (h : LinearMap.trace R M (f ∘ₗ f) = 0) :
    LinearMap.trace R M f = 0 := by
  sorry
