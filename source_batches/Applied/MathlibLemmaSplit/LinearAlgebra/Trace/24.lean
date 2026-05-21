import Mathlib

lemma LinearMap.trace_eq_sum_trace_restrict
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (p q : Submodule R M) (hpq : p ⊓ q = ⊥) (hSup : p ⊔ q = ⊤)
    [Module.Free R p] [Module.Free R q] [Module.Finite R p] [Module.Finite R q]
    (f : M →ₗ[R] M) (hf₁ : f.range ≤ p ⊔ q) :
    LinearMap.trace R M f =
      LinearMap.trace R p (Submodule.restrictScalarsSubmodule f p) +
        LinearMap.trace R q (Submodule.restrictScalarsSubmodule f q) := by
  sorry
