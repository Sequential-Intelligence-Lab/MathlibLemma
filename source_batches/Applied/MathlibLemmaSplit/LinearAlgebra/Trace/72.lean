import Mathlib

lemma LinearMap.trace_neg
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] :
    LinearMap.trace R M (-LinearMap.id : M →ₗ[R] M) =
      -(finrank R M : R) := by
  sorry
