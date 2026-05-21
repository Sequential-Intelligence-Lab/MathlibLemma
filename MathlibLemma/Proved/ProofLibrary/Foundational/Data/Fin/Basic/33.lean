import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.zero_lt_iff_ne_zero {n : ℕ} [NeZero n] (i : Fin n) : 0 < i ↔ i ≠ 0 := by
  have h₁ : 0 < i ↔ 0 < (i : ℕ) := by
    constructor
    · -- Prove the forward direction: if 0 < i, then 0 < (i : ℕ)
      intro h
      have h₂ : (0 : ℕ) < (i : ℕ) := by
        -- Since 0 < i in Fin n, the underlying natural numbers satisfy 0 < (i : ℕ)
        have h₃ : (0 : Fin n) < i := h
        have h₄ : (0 : Fin n) < i := h₃
        -- Use the definition of < in Fin n, which is the same as < on the underlying natural numbers
        exact by
          simpa [Fin.ext_iff] using h₄
      exact h₂
    · -- Prove the reverse direction: if 0 < (i : ℕ), then 0 < i
      intro h
      have h₂ : (0 : Fin n) < i := by
        -- Since 0 < (i : ℕ), we have 0 < i in Fin n
        have h₃ : (0 : ℕ) < (i : ℕ) := h
        -- Use the definition of < in Fin n, which is the same as < on the underlying natural numbers
        exact by
          simpa [Fin.ext_iff] using h₃
      exact h₂
  
  have h₂ : 0 < (i : ℕ) ↔ (i : ℕ) ≠ 0 := by
    constructor
    · -- Prove the forward direction: if 0 < (i : ℕ), then (i : ℕ) ≠ 0
      intro h
      -- If 0 < (i : ℕ), then (i : ℕ) cannot be 0
      intro h₁
      linarith
    · -- Prove the reverse direction: if (i : ℕ) ≠ 0, then 0 < (i : ℕ)
      intro h
      -- Since (i : ℕ) is a natural number and not 0, it must be at least 1
      have h₁ : (i : ℕ) ≠ 0 := h
      have h₂ : 0 < (i : ℕ) := by
        by_contra h₃
        -- If ¬(0 < (i : ℕ)), then (i : ℕ) = 0
        have h₄ : (i : ℕ) = 0 := by
          omega
        -- This contradicts (i : ℕ) ≠ 0
        contradiction
      exact h₂
  
  have h₃ : (i : ℕ) ≠ 0 ↔ i ≠ 0 := by
    constructor
    · -- Prove the forward direction: if (i : ℕ) ≠ 0, then i ≠ 0
      intro h
      intro h₁
      -- If i = 0, then (i : ℕ) = 0, which contradicts (i : ℕ) ≠ 0
      have h₂ : (i : ℕ) = 0 := by
        simp [h₁]
      contradiction
    · -- Prove the reverse direction: if i ≠ 0, then (i : ℕ) ≠ 0
      intro h
      intro h₁
      -- If (i : ℕ) = 0, then i = 0, which contradicts i ≠ 0
      have h₂ : i = 0 := by
        have h₃ : (i : ℕ) = 0 := h₁
        have h₄ : i.val = 0 := by simpa [Fin.val_zero] using h₃
        have h₅ : i = 0 := by
          apply Fin.ext
          simp_all [Fin.val_zero]
        exact h₅
      contradiction
  
  have h₄ : 0 < i ↔ i ≠ 0 := by
    -- Use the chain of equivalences to combine all the previous results
    rw [h₁]
    rw [h₂]
    rw [h₃]
  
  apply h₄
