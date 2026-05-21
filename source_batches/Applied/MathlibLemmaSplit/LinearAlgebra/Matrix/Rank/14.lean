import Mathlib

lemma Matrix.rank_eq_card_height_iff_surjective_mulVec {R m n} [CommRing R]
    [Fintype m] [Nontrivial R] (A : Matrix m n R) :
    A.rank = Fintype.card m ↔ Function.Surjective A.mulVec := by
  sorry
