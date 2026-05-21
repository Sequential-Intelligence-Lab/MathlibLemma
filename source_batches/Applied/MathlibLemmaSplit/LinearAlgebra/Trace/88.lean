import Mathlib

lemma LinearMap.trace_eq_zero_of_involutive_neg
    {R : Type*} [CommRing R] [CharZero R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (h : f ∘ₗ f = -LinearMap.id) :
    LinearMap.trace R M f = 0 := by
  sorry
