import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.lt_last_iff_ne_last' {n : ℕ} (i : Fin (n + 1)) : i < Fin.last n ↔ i ≠ Fin.last n := by
  constructor
  · -- Assume i < Fin.last n, prove i ≠ Fin.last n
    intro h
    intro heq
    have h1 : i.val < (Fin.last n : Fin (n + 1)).val := by
      exact h
    rw [heq] at h1
    have h2 : (Fin.last n : Fin (n + 1)).val < (Fin.last n : Fin (n + 1)).val := by
      simpa using h1
    exfalso
    have h7 : (Fin.last n : Fin (n + 1)).val ≥ (Fin.last n : Fin (n + 1)).val := by 
      apply le_rfl
    linarith
  · -- Assume i ≠ Fin.last n, prove i < Fin.last n
    intro hne
    have h1 : i.val < (n + 1 : ℕ) := by
      exact i.isLt
    have h2 : (Fin.last n : Fin (n + 1)).val = n := by
      simp [Fin.last]
    by_contra h
    push_neg at h
    have h3 : i.val ≥ n := by
      omega
    have h4 : i.val = n := by
      omega
    have h5 : i = (Fin.last n : Fin (n + 1)) := by
      have h7 : i.val = (Fin.last n : Fin (n + 1)).val := by
        have h8 : (Fin.last n : Fin (n + 1)).val = n := by
          simp [Fin.last]
        rw [h8]
        omega
      exact Fin.eq_of_val_eq h7
    have h11 : i = (Fin.last n : Fin (n + 1)) := h5
    have h12 : i ≠ (Fin.last n : Fin (n + 1)) := hne
    tauto