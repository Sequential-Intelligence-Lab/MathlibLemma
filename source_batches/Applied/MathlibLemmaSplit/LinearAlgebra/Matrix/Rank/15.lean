import Mathlib

lemma Matrix.rank_eq_min_card_iff_bijective {R m n} [CommRing R]
    [Fintype m] [Fintype n] [Nontrivial R] (A : Matrix m n R) :
    A.rank = min (Fintype.card m) (Fintype.card n) →
    Function.Bijective A.mulVec := by
  sorry
