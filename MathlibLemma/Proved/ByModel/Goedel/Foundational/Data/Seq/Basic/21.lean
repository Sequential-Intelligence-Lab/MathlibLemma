import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

lemma Seq.get?_eq_get?_of_prefix
    {s t : Seq α}
    (h : ∀ n x, s.get? n = some x → t.get? n = some x)
    {n} (ht : t.TerminatedAt n) :
    s.get? n = none := by
  have h_tnone : t.get? n = none := by
    sorry
  
  have h_main : s.get? n = none := by
    sorry
  
  exact h_main