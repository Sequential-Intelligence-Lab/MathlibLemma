import Mathlib

lemma LinearMap.trace_eq_sum_apply_basis
    {R : Type*} [CommSemiring R]
    {ι : Type*} [DecidableEq ι] [Fintype ι]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      ∑ i, b.repr (f (b i)) i := by
  sorry
