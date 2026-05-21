import Mathlib

lemma Basis.toMatrix_column_eq_repr
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (j : κ) :
  Matrix.col j (e.toMatrix v) =
    (e.repr (v j)) := by
  sorry
