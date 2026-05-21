import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.val_inj_iff {n : ℕ} {i j : Fin n} : (i : ℕ) = j ↔ i = j := by
  have h_main : (i : ℕ) = (j : ℕ) ↔ i = j := by
    constructor
    · -- Prove the forward direction: if (i : ℕ) = (j : ℕ), then i = j
      intro h
      -- Use the fact that the val function is injective to deduce i = j
      apply Fin.ext
      -- Simplify the hypothesis to show that the val fields are equal
      simpa [Fin.val_eq_val] using h
    · -- Prove the backward direction: if i = j, then (i : ℕ) = (j : ℕ)
      intro h
      -- Substitute j with i using the equality i = j
      rw [h]
      <;> simp
  
  -- Since (j : ℕ) is the same as (j : ℕ), we can directly use h_main
  simpa [h_main] using h_main