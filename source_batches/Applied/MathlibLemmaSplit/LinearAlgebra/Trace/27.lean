import Mathlib

lemma LinearMap.trace_restrict_submodule_eq
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] (p : Submodule R M)
    [Module.Free R p] [Module.Finite R p]
    (f : M →ₗ[R] M) (hf : ∀ x ∈ p, f x ∈ p) :
    LinearMap.trace R p (Submodule.restrict f hf) =
      LinearMap.trace R M (Submodule.subtype p ∘ₗ f ∘ₗ p.subtype.restrictScalars) := by
  sorry
