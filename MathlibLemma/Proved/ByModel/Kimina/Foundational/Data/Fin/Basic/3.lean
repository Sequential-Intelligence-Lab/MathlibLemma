import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.val_inj_iff {n : ℕ} {i j : Fin n} : (i : ℕ) = j ↔ i = j := by
  constructor
  · -- Assume (i : ℕ) = j, prove i = j
    intro h
    have h1 : (i : ℕ) = (j : ℕ) := by
      simpa using h
    have h7 : i = j := by
      apply Fin.ext
      · -- Show that i.val = j.val
        have h6 : i.val = j.val := by
          have h7 : (i : ℕ) = (j : ℕ) := h1
          simp [Fin] at h7 ⊢
          all_goals omega
        exact h6
    exact h7
  · -- Assume i = j, prove (i : ℕ) = j
    intro h
    rw [h]