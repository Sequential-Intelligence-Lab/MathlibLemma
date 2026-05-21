import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.eq_last_or_lt_last {n : ℕ} (i : Fin (n + 1)) : i = Fin.last n ∨ i < Fin.last n := by
  have h1 : i.val ≤ n := by
    have h2 : i.val < (n + 1 : ℕ) := by
      exact i.isLt
    omega
  by_cases h3 : i.val = n
  · -- Case where i.val = n, so i = Fin.last n
    left
    have h4 : i = Fin.last n := by
      have h5 : i.val = n := h3
      have h6 : (Fin.last n : Fin (n + 1)).val = n := by
        simp [Fin.last]
      have h7 : i = (Fin.last n : Fin (n + 1)) := by
        apply Fin.ext
        all_goals
          try simp [h5, h6]
          all_goals try omega
      exact h7
    exact h4
  · -- Case where i.val ≠ n, so i.val < n
    right
    have h4 : i.val < n := by
      omega
    have h5 : i.val < (Fin.last n : Fin (n + 1)).val := by
      have h6 : (Fin.last n : Fin (n + 1)).val = n := by
        simp [Fin.last]
      rw [h6]
      omega
    have h7 : i < (Fin.last n : Fin (n + 1)) := by
      apply Fin.lt_iff_val_lt_val.mpr
      all_goals
        try simpa using h5
    exact h7