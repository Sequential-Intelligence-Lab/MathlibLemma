import Mathlib

lemma vecMulVec_eq_rank_one [CommSemiring α]
    [Nonempty m] [Nonempty n] {w : m → α} {v : n → α}
    (hw : w ≠ 0) (hv : v ≠ 0) :
    (Matrix.vecMulVec w v).rank = 1 := by
  sorry
