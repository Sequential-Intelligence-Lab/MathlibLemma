import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


namespace Matrix

variable {n α : Type _}

lemma diag_updateColumn_self
    [DecidableEq n] (A : Matrix n n α) (i : n) (c : n → α) :
    (A.updateCol i c).diag i = c i := by
  have h1 : (A.updateCol i c).diag i = ((A.updateCol i c) i) i := by
    rfl
  rw [h1]
  -- Now we need to show that ((A.updateCol i c) i) i = c i
  have h2 : ((A.updateCol i c) i) i = c i := by
    simp [Matrix.updateCol_apply, if_pos]
  exact h2
end Matrix