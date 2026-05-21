import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem stoppedProcess_nonneg
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ}
    (h0 : ∀ n, (0 : Ω → ℝ) ≤ f n) {τ : Ω → ℕ} :
    ∀ n ω, 0 ≤ f (min n (τ ω)) ω := by
  intro n ω
  have h₁ : (0 : Ω → ℝ) ≤ f (min n (τ ω)) := by
    -- Apply the given non-negativity condition to the index `min n (τ ω)`
    have h₁ : (0 : Ω → ℝ) ≤ f (min n (τ ω)) := h0 (min n (τ ω))
    exact h₁
  
  have h₂ : 0 ≤ f (min n (τ ω)) ω := by
    -- Since `(0 : Ω → ℝ) ≤ f (min n (τ ω))`, we have `0 ≤ f (min n (τ ω)) ω` for any `ω`
    have h₃ : (0 : Ω → ℝ) ω ≤ (f (min n (τ ω))) ω := h₁ ω
    -- Simplify the expression to get `0 ≤ f (min n (τ ω)) ω`
    norm_num at h₃ ⊢
    <;> simpa using h₃
  
  exact h₂
