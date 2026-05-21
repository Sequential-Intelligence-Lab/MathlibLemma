import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.log_prod_le_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 1 ≤ f a) :
    Real.log (s.prod f) ≤ s.sum (fun a => Real.log (f a)) := by
  have h5 : Real.log (s.prod f) = s.sum (fun a : α => Real.log (f a)) := by
    have h6 : ∀ a ∈ s, f a > 0 := by
      intro a ha
      have h7 : 1 ≤ f a := hf a ha
      linarith
    rw [Real.log_prod]
    all_goals
      try { 
        intro a ha
        have h8 : f a > 0 := h6 a ha
        all_goals try linarith
      }
  rw [h5]
  all_goals
    try { 
      apply Finset.sum_le_sum
      intro a ha
      have h9 : Real.log (f a) ≤ Real.log (f a) := by
        linarith
      exact h9
    }
