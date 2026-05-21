import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.max'_filter_lt {α : Type _} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ x < a).Nonempty) :
    (s.filter fun x ↦ x < a).max' hs < a := by
  have h_max_mem : (s.filter fun x ↦ x < a).max' hs ∈ s.filter (fun x ↦ x < a) := by
    apply Finset.max'_mem
    <;> assumption
  
  have h_main : (s.filter fun x ↦ x < a).max' hs < a := by
    have h₁ : (s.filter fun x ↦ x < a).max' hs ∈ s.filter (fun x ↦ x < a) := h_max_mem
    have h₂ : (s.filter fun x ↦ x < a).max' hs < a := by
      -- Since the max' is in the filtered set, it must satisfy the condition x < a
      have h₃ : (s.filter fun x ↦ x < a).max' hs ∈ s.filter (fun x ↦ x < a) := h₁
      have h₄ : (s.filter fun x ↦ x < a).max' hs < a := by
        -- Extract the condition x < a from the membership in the filtered set
        simp only [Finset.mem_filter] at h₃
        -- h₃ now gives us that (s.filter ...).max' hs is in s and (s.filter ...).max' hs < a
        exact h₃.2
      exact h₄
    exact h₂
  
  exact h_main