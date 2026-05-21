import Mathlib

lemma LinearMap.trace_comp_bijective
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module R M] [Module R N]
    (f : M →ₗ[R] N) (g : N →ₗ[R] M)
    (hf : Function.Bijective f) (hg : Function.Bijective g) :
    LinearMap.trace R M (g ∘ₗ f) = LinearMap.trace R N (f ∘ₗ g) := by
  sorry
