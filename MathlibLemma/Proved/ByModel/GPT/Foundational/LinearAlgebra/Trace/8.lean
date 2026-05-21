import Mathlib

lemma LinearMap.trace_comp_self
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ f) =
      LinearMap.trace R M (f * f) := by
  -- First show the two endomorphisms are equal
  have h : f ∘ₗ f = f * f := by
    ext x
    simp
  -- Then rewrite using this equality
  simpa [h]