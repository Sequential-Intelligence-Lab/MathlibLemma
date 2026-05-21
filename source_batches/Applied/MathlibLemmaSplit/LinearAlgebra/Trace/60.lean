import Mathlib

lemma LinearMap.trace_range_le
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f : M →ₗ[R] M) (p : Submodule R M) (hp : f.range ≤ p)
    [Module.Free R p] [Module.Finite R p] :
    LinearMap.trace R p (Submodule.restrictRange f p hp) =
      LinearMap.trace R M f := by
  sorry
