import Mathlib

lemma LinearMap.trace_eq_sum_diagonal
    {R : Type*} [CommSemiring R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      ∑ i, (LinearMap.toMatrix b b f) i i := by
  sorry
