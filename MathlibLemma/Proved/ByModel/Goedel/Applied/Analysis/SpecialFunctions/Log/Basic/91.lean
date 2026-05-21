import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_neg_on_between_zero_one :
    ∀ x ∈ Set.Ioo (0 : ℝ) 1, Real.log x < 0 := by
  intro x hx
  have h₁ : x < 1 := by
    -- Extract the upper bound of the interval from the hypothesis hx
    have h₁ : x < 1 := hx.2
    exact h₁
  
  have h₂ : Real.log x < Real.log 1 := by
    -- Use the property that the logarithm function is strictly increasing
    have h₂ : x < 1 := h₁
    have h₃ : 0 < x := hx.1
    -- Apply the strictly increasing property of the logarithm function
    have h₄ : Real.log x < Real.log 1 := Real.log_lt_log (by linarith) h₂
    exact h₄
  
  have h₃ : Real.log 1 = (0 : ℝ) := by
    norm_num [Real.log_one]
    <;>
    simp_all
    <;>
    norm_num
    <;>
    linarith
  
  have h₄ : Real.log x < 0 := by
    have h₄ : Real.log x < Real.log 1 := h₂
    have h₅ : Real.log 1 = (0 : ℝ) := h₃
    -- Substitute Real.log 1 with 0 in the inequality
    rw [h₅] at h₄
    -- Now h₄ directly gives us Real.log x < 0
    exact h₄
  
  exact h₄