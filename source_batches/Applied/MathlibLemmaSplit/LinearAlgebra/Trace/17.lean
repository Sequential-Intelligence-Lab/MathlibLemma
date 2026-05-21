import Mathlib

lemma LinearMap.trace_eq_trace_of_linearIsometry
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [InnerProductSpace R M] [InnerProductSpace R N]
    (e : M ≃ₗᵢ[R] N) (f : M →ₗ[R] M) :
    LinearMap.trace R N (e.toLinearIsometry.toLinearEquiv.conj f) =
      LinearMap.trace R M f := by
  sorry
