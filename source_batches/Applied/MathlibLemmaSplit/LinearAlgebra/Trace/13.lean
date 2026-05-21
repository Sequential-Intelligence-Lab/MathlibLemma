import Mathlib

lemma LinearMap.trace_eq_sum_eigenvalues
    {R : Type*} [IsAlgClosed R] [CharZero R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      (∑ λi : (f.toLinearMap.eigenvalues.toMultiset), i.1) := by
  sorry
