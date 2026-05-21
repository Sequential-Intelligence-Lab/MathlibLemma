import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.rank_symm_eq_rank
    {R ι} [Field R] [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R)
    (h : A.transpose = A) :
    A.rank = A.transpose.rank := by
  have h_main : A.rank = A.transpose.rank := by
    -- Use the general theorem that the rank of a matrix is equal to the rank of its transpose.
    rw [Matrix.rank_transpose]
  -- The result follows directly from the theorem.
  exact h_main