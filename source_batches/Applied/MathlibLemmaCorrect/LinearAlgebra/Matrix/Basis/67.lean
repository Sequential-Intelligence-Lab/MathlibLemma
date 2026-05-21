import Mathlib

lemma Basis.toMatrixEquiv_smul
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (c : R) (v : ι → M) :
  e.toMatrixEquiv (fun i ↦ c • v i) =
    c • e.toMatrixEquiv v := by
  sorry
