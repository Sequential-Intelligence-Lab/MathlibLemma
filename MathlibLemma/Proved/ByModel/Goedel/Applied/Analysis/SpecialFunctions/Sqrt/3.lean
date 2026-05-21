import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_injective_on_Ici : Set.InjOn Real.sqrt (Set.Ici (0 : ℝ)) := by
  have h_main : ∀ (x : ℝ), x ∈ Set.Ici (0 : ℝ) → ∀ (y : ℝ), y ∈ Set.Ici (0 : ℝ) → Real.sqrt x = Real.sqrt y → x = y := by
    intro x hx y hy h
    have h₁ : 0 ≤ x := by exact hx
    have h₂ : 0 ≤ y := by exact hy
    have h₃ : Real.sqrt x = Real.sqrt y := h
    have h₄ : (Real.sqrt x) ^ 2 = (Real.sqrt y) ^ 2 := by rw [h₃]
    have h₅ : x = y := by
      have h₅₁ : (Real.sqrt x) ^ 2 = x := by
        rw [Real.sq_sqrt] <;> linarith
      have h₅₂ : (Real.sqrt y) ^ 2 = y := by
        rw [Real.sq_sqrt] <;> linarith
      linarith
    exact h₅
  
  exact fun x hx y hy h => h_main x hx y hy h