import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.rank_symm_eq_rank
    {R ι} [Field R] [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R)
    (h : A.transpose = A) :
    A.rank = A.transpose.rank := by
  -- Since A is symmetric, we have A.transpose = A by the given hypothesis.
  rw [h]
  -- The rank of a matrix is equal to the rank of its transpose, which is a fundamental property of matrix rank.
  -- Therefore, A.rank = A.transpose.rank is directly true by this property.
  <;> rfl