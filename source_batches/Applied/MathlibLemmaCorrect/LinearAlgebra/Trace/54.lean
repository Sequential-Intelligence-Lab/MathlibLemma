import Mathlib

lemma LinearMap.trace_symmLinear
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M]
    (B : BilinForm R M)
    (f : M →ₗ[R] M) (hf : LinearIsometrySymmetric B f) :
    LinearMap.trace R M f = LinearMap.trace R M f := by
  sorry
