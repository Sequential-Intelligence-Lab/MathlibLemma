import Mathlib

lemma Basis.toMatrixEquiv_sub
  {ι : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv (fun i ↦ v i - w i) =
    e.toMatrixEquiv v - e.toMatrixEquiv w := by
  sorry
