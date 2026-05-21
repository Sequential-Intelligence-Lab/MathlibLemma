import Mathlib

lemma LinearMap.trace_semisimple_decomposition
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (s n : M →ₗ[R] M)
    (hsn : f = s + n) (hs : IsSemisimple s) (hn : IsNilpotent n)
    (hcomm : s * n = n * s) :
    LinearMap.trace R M f = LinearMap.trace R M s := by
  sorry
