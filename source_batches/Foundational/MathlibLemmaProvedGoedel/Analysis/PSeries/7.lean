import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma SuccDiffBounded.succDiff_nonneg {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : Monotone u) :
    ∀ n, u (n + 1) - u n ≠ 0 → 0 < u (n + 1) - u n := by
  intro n hn
  have h_main : 0 < u (n + 1) - u n := by
    have h₁ : u n ≤ u (n + 1) := hu (by linarith)
    have h₂ : u (n + 1) - u n ≠ 0 := hn
    have h₃ : 0 < u (n + 1) - u n := by
      -- Since u(n + 1) - u(n) is a natural number and not zero, it must be at least 1.
      have h₄ : u (n + 1) - u n > 0 := by
        by_contra h₄
        -- If u(n + 1) - u(n) is not positive, then it must be zero.
        have h₅ : u (n + 1) - u n = 0 := by
          have h₅₁ : u (n + 1) - u n ≤ 0 := by
            omega
          have h₅₂ : u (n + 1) - u n ≥ 0 := by
            omega
          omega
        -- This contradicts the assumption that u(n + 1) - u(n) ≠ 0.
        contradiction
      omega
    exact h₃
  exact h_main