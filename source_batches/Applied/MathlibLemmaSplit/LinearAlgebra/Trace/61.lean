import Mathlib

lemma LinearMap.trace_eq_trace_of_injective_conj
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    (e : M ≃ₗ[R] N) (f : M →ₗ[R] M)
    (h : Function.Injective e) :
    LinearMap.trace R N (e.conj f) = LinearMap.trace R M f := by
  sorry
