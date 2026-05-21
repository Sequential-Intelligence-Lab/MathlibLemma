import Mathlib

lemma Basis.toMatrixEquiv_comp
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [Fintype ι] [Fintype κ]
  (e : Basis ι R M) (f : Basis κ R (ι → M)) (v : κ → ι → M) :
  e.toMatrixEquiv (fun i ↦ ∑ j, f.repr (v j i) j • e i) =
    (Matrix.blockDiagonal fun j ↦ e.toMatrix fun i ↦ v j i) := by
  sorry
