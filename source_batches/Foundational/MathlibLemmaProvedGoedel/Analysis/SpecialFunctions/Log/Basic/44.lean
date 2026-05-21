import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_prod_le_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 1 ≤ f a) :
    Real.log (s.prod f) ≤ s.sum (fun a => Real.log (f a)) := by
  have h_ne_zero : ∀ a ∈ s, f a ≠ 0 := by
    intro a ha
    have h₁ : 1 ≤ f a := hf a ha
    have h₂ : f a > 0 := by linarith
    -- Since f(a) > 0, it cannot be zero.
    linarith
  
  have h_main : Real.log (s.prod f) = s.sum (fun a => Real.log (f a)) := by
    have h₂ : Real.log (s.prod f) = s.sum (fun a => Real.log (f a)) := by
      apply Real.log_prod
      intro i hi
      exact h_ne_zero i hi
    exact h₂
  
  have h_final : Real.log (s.prod f) ≤ s.sum (fun a => Real.log (f a)) := by
    rw [h_main]
    <;>
    linarith
  
  exact h_final