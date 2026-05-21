import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.succ_ne_self {n : ℕ} {i : Fin n} : i.succ ≠ i.castSucc := by
  intro h
  have h1 : i.succ.val = i.castSucc.val := by 
    rw [h]
  simp [Fin.succ, Fin.castSucc] at h1
  all_goals omega