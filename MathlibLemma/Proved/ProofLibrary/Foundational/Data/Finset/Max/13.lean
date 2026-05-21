import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_filter_gt {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ a < x).Nonempty) :
    a < (s.filter (fun x ↦ a < x)).min' hs := by
  have h_min_mem : (s.filter (fun x ↦ a < x)).min' hs ∈ s.filter (fun x ↦ a < x) := by
    apply Finset.min'_mem
    <;> assumption
  
  have h_a_lt_min : a < (s.filter (fun x ↦ a < x)).min' hs := by
    have h₁ : a < (s.filter (fun x ↦ a < x)).min' hs := by
      -- Since the minimum element is in the filtered set, it must satisfy the condition `a < x`
      have h₂ : (s.filter (fun x ↦ a < x)).min' hs ∈ s.filter (fun x ↦ a < x) := h_min_mem
      -- Extract the condition `a < x` from the membership in the filtered set
      have h₃ : a < (s.filter (fun x ↦ a < x)).min' hs := by
        simp only [Finset.mem_filter] at h₂
        -- The second part of the conjunction in `h₂` directly gives us `a < (s.filter (fun x ↦ a < x)).min' hs`
        exact h₂.2
      exact h₃
    exact h₁
  
  exact h_a_lt_min
