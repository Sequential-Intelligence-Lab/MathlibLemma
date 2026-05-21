import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace Matrix

variable {n α : Type _}

lemma diag_updateColumn_self
    [DecidableEq n] (A : Matrix n n α) (i : n) (c : n → α) :
    (A.updateCol i c).diag i = c i := by
  simp [Matrix.diag_apply, Matrix.updateCol_apply]

end Matrix