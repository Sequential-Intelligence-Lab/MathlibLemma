import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.eq_zero_of_val_eq_zero {n : ℕ} (i : Fin n) (h : i.val = 0) :
    i = ⟨0, by
      -- placeholder proof of 0 < n (or 0 < n.succ, etc.) if needed
      sorry⟩ := by
  have h1 : i.val < n := i.isLt
  have hn : 0 < n := by
    rw [show i.val = 0 by exact h] at h1
    all_goals omega
  have h2 : i = ⟨0, hn⟩ := by
    have h3 : i.val = (0 : ℕ) := by exact_mod_cast h
    simp_all [Fin.ext_iff, h3, hn]
  exact h2