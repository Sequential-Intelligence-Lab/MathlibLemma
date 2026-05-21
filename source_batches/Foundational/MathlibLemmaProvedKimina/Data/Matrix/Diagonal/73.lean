import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma diag_blockDiagonal'
    {ι n : Type _} {α : Type _}
    [Zero α] [DecidableEq ι] [DecidableEq n]
    [Fintype ι] [Fintype n]
    (M : ι → Matrix n n α) (i : n × ι) :
    Matrix.diag (Matrix.blockDiagonal M) i = (M i.2) i.1 i.1 := by
  simp [Matrix.diag, Matrix.blockDiagonal]
  all_goals aesop