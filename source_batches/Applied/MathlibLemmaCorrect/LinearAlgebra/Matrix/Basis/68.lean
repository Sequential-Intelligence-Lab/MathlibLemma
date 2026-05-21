import Mathlib

lemma Basis.toMatrixEquiv_neg
  {ι : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  e.toMatrixEquiv (fun i ↦ - v i) =
    - e.toMatrixEquiv v := by
  sorry
