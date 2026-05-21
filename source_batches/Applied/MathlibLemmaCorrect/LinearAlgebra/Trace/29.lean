import Mathlib

lemma LinearMap.trace_restrict_bot
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] (f : M →ₗ[R] M) :
    LinearMap.trace R ⊥ (Submodule.restrictScalarsBot f) = 0 := by
  sorry
