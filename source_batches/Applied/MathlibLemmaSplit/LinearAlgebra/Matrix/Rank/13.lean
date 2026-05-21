import Mathlib

lemma Matrix.rank_eq_card_width_iff_injective_mulVec {R m n} [CommRing R]
    [Fintype n] [Nontrivial R] (A : Matrix m n R) :
    A.rank = Fintype.card n ↔ Function.Injective A.mulVec := by
  sorry
