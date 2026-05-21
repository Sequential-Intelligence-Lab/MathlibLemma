import Mathlib

lemma LinearMap.trace_blockDiagonal
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]
    [∀ i, Module.Free R (M i)] [∀ i, Module.Finite R (M i)]
    (f : ∀ i, M i →ₗ[R] M i) :
    LinearMap.trace R (∀ i, M i)
      (LinearMap.blockDiagonal f) =
      ∑ i, LinearMap.trace R (M i) (f i) := by
  sorry
