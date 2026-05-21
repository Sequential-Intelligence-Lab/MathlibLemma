import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Matrix.rank_antisymm_eq_rank
    {R n} [Field R] [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : Matrix.transpose A = -A) :
    Matrix.rank A = Matrix.rank (Matrix.transpose A) := by 
  have h1 : Matrix.rank A = Matrix.rank (Matrix.transpose A) := by
    rw [Matrix.rank_transpose]
  exact h1