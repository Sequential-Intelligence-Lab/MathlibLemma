import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.castSucc_le_iff {n : ℕ} {i j : Fin n} :
    (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j ↔ i ≤ j := by
  have h_main : (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j ↔ i ≤ j := by
    constructor
    · -- Prove the forward direction: if (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j, then i ≤ j
      intro h
      -- Extract the underlying natural numbers and their properties
      have h₁ : i.val ≤ j.val := by
        -- Since (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j, their values as natural numbers must satisfy i.val ≤ j.val
        have h₂ : (Fin.castSucc i : Fin (n + 1)).val ≤ (Fin.castSucc j : Fin (n + 1)).val := by
          exact h
        -- Simplify the values of Fin.castSucc i and Fin.castSucc j
        simp [Fin.castSucc, Fin.val_mk] at h₂ ⊢
        <;> omega
      -- Since i.val ≤ j.val, we have i ≤ j in Fin n
      exact Fin.le_def.mpr h₁
    · -- Prove the reverse direction: if i ≤ j, then (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j
      intro h
      -- Extract the underlying natural numbers and their properties
      have h₁ : i.val ≤ j.val := by
        -- Since i ≤ j in Fin n, their values as natural numbers must satisfy i.val ≤ j.val
        exact Fin.le_def.mp h
      -- Since i.val ≤ j.val, we have (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j
      have h₂ : (Fin.castSucc i : Fin (n + 1)).val ≤ (Fin.castSucc j : Fin (n + 1)).val := by
        simp [Fin.castSucc, Fin.val_mk]
        <;> omega
      -- Therefore, (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j in Fin (n + 1)
      exact Fin.le_def.mpr h₂
  exact h_main