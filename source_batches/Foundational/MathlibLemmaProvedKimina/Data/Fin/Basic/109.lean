import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.eq_last_of_not_lt_last {n : ℕ} {i : Fin (n + 1)} (h : ¬ i < Fin.last n) :
    i = Fin.last n := by
  have h1 : i.val ≤ n := by
    have h4 : i.val < (n + 1 : ℕ) := by 
      exact i.isLt
    omega
  have h5 : i.val ≥ n := by
    by_contra h3
    push_neg at h3
    have h3' : i < Fin.last n := by
      simp [Fin.ext_iff, Fin.val_mk, Fin.last] at *
      all_goals omega
    exfalso
    exact h h3'
  have h6 : i.val = n := by
    omega
  simp [Fin.ext_iff, Fin.val_mk, Fin.last] at *
  all_goals omega