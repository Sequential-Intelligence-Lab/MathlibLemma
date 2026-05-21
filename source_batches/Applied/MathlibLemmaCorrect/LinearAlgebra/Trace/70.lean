import Mathlib

lemma LinearMap.trace_map_submodule_quotient
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (p : Submodule R M)
    [Module.Free R M] [Module.Finite R M] [Module.Free R p] [Module.Finite R p]
    (f : M →ₗ[R] M) (hf : ∀ x ∈ p, f x ∈ p)
    [Module.Free R (M ⧸ p)] [Module.Finite R (M ⧸ p)] :
    LinearMap.trace R M f =
      LinearMap.trace R p (Submodule.restrict f hf) +
        LinearMap.trace R (M ⧸ p) (Submodule.mapQ f p hf) := by
  sorry
