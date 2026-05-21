import Mathlib

lemma vecMulVec_rank_one [Mul α] (w : m → α) (v : n → α) :
    (Matrix.vecMulVec w v).rank ≤ 1 := by
  sorry
