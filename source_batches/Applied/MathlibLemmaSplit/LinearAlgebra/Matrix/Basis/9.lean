import Mathlib

lemma Basis.toMatrix_eq_diagonal_iff_unitsSMul
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) (w : ι → R) :
  e.toMatrix v = Matrix.diagonal w →
    ∀ i, ∃ u : Rˣ, v i = (u : R) • e i := by
  sorry
