import Mathlib

lemma Basis.toMatrix_row_eq_coord
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) (i : ι) :
  Matrix.row i (e.toMatrix v) =
    fun j ↦ e.repr (v j) i := by
  sorry
