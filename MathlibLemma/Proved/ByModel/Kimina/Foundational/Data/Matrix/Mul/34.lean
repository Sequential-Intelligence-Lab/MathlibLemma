import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma dotProduct_mulVec_row
    [Fintype n] [DecidableEq n] [NonUnitalSemiring α]
    (A : Matrix m n α) (v : n → α) (i : m) :
    Matrix.mulVec A v i =
      ∑ j : n, A i j * v j := by
  simp [Matrix.mulVec, Finset.sum_congr]
  all_goals try { aesop }