import Mathlib

lemma LinearMap.trace_eq_zero_of_trace_mul_eq_zero
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M)
    (h : LinearMap.trace R M (f ∘ₗ g) = 0)
    (hg : LinearMap.trace R M g ≠ 0) :
    LinearMap.trace R M f = 0 := by
  sorry
