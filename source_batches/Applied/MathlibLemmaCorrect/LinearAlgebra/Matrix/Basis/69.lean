import Mathlib

lemma Basis.toMatrixEquiv_add
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv (fun i ↦ v i + w i) =
    e.toMatrixEquiv v + e.toMatrixEquiv w := by
  sorry
