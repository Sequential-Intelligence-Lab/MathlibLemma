import Mathlib

lemma LinearMap.trace_comp_eq_traceCompOpp
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g h : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ g ∘ₗ h) =
      LinearMap.trace R M (h ∘ₗ g ∘ₗ f) := by
  sorry
