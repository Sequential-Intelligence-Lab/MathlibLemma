import Mathlib

universe u v w

-- NOTE: This is not true in general.
-- A left inverse of a linear map `(ι → R) →ₗ[R] M` would exhibit `(ι → R)` as a retract of `M`,
-- which typically requires extra structure/assumptions (e.g. choosing a basis of `M`, or assuming
-- `M` is free of rank `ι`). A provable variant uses a given `Basis ι R M` and `e.toMatrixEquiv`.
lemma Basis_toMatrixEquiv_left_inv
  {ι : Type u} {R : Type v} {M : Type w}
  [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι] :
  ∃ (f : (ι → R) →ₗ[R] M) (g : M →ₗ[R] (ι → R)),
    Function.LeftInverse g f := by
  sorry
