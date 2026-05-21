import Mathlib

lemma Matrix.rank_antisymm_eq_rank
    {R n} [Field R] [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : Aᵀ = -A) :
    A.rank = Aᵀ.rank := by
  sorry
