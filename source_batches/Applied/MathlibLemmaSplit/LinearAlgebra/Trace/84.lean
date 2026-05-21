import Mathlib

lemma LinearMap.trace_equiv_subSingleton
    {R : Type*} [CommSemiring R]
    {M N : Type*} [Subsingleton M] [Subsingleton N]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    (e : M ≃ₗ[R] N) :
    LinearMap.trace R M (LinearMap.id) = LinearMap.trace R N (LinearMap.id) := by
  sorry
