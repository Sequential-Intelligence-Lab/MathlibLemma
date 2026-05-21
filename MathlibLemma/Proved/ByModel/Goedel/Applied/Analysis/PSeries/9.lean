import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma StrictMono.succDiff_ne_zero {u : ℕ → ℕ} (hu : StrictMono u) :
    ∀ n, u (n + 1) - u n ≠ 0 := by
  intro n
  have h₁ : n < n + 1 := by
    -- Prove that n < n + 1 for any natural number n.
    linarith
  
  have h₂ : u n < u (n + 1) := by
    -- Since u is strictly increasing, if n < n + 1, then u n < u (n + 1).
    apply hu.lt_iff_lt.mpr
    <;> exact h₁
  
  have h₃ : u (n + 1) - u n ≠ 0 := by
    -- If u (n + 1) - u n = 0, then u (n + 1) ≤ u n, which contradicts u n < u (n + 1).
    intro h
    have h₄ : u (n + 1) ≤ u n := by
      have h₅ : u (n + 1) - u n = 0 := h
      have h₆ : u (n + 1) ≤ u n := by
        -- Use the property of natural number subtraction to deduce u (n + 1) ≤ u n.
        have h₇ : u (n + 1) - u n = 0 := h₅
        have h₈ : u (n + 1) ≤ u n := by
          -- If a - b = 0, then a ≤ b.
          omega
        exact h₈
      exact h₆
    -- Since u n < u (n + 1), we have u (n + 1) ≤ u n, which is a contradiction.
    have h₅ : u n < u (n + 1) := h₂
    omega
  
  exact h₃