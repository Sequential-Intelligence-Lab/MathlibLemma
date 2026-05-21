import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.zero_lt_iff_ne_zero {n : ℕ} [NeZero n] (i : Fin n) : 0 < i ↔ i ≠ 0 := by
  constructor
  · -- Assume 0 < i, prove i ≠ 0
    intro h
    intro h_eq
    rw [h_eq] at h
    simp at h
  · -- Assume i ≠ 0, prove 0 < i
    intro h
    have h1 : i.val > 0 := by
      by_contra h_eq
      push_neg at h_eq
      have h2 : i.val = 0 := by
        omega
      have h3 : i = 0 := by
        simp [Fin.ext_iff, h2]
      tauto
    have h2 : (0 : Fin n) < i := by
      simp [Fin.lt_iff_val_lt_val, h1]
    exact h2