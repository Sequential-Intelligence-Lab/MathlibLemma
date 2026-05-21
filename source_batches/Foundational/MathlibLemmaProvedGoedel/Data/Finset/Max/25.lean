import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_eq_min'_image_id {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.min' hs = (s.image id).min' (hs.image _) := by
  have h_min_image_in_s : (s.image id).min' (hs.image _) ∈ s := by
    have h₁ : (s.image id).min' (hs.image _) ∈ s.image id := Finset.min'_mem (s.image id) (hs.image _)
    have h₂ : (s.image id).min' (hs.image _) ∈ s := by
      simpa [Finset.mem_image] using h₁
    exact h₂
  
  have h_min_s_le_min_image : s.min' hs ≤ (s.image id).min' (hs.image _) := by
    have h₁ : (s.image id).min' (hs.image _) ∈ s := h_min_image_in_s
    have h₂ : s.min' hs ≤ (s.image id).min' (hs.image _) := by
      apply Finset.min'_le s ((s.image id).min' (hs.image _)) h₁
    exact h₂
  
  have h_min_s_in_image : s.min' hs ∈ s.image id := by
    have h₁ : s.min' hs ∈ s := Finset.min'_mem s hs
    have h₂ : s.min' hs ∈ s.image id := by
      apply Finset.mem_image.mpr
      refine' ⟨s.min' hs, h₁, _⟩
      <;> simp
    exact h₂
  
  have h_min_image_le_min_s : (s.image id).min' (hs.image _) ≤ s.min' hs := by
    have h₁ : s.min' hs ∈ s.image id := h_min_s_in_image
    have h₂ : (s.image id).min' (hs.image _) ≤ s.min' hs := by
      apply Finset.min'_le (s.image id) (s.min' hs) h₁
    exact h₂
  
  have h_main : s.min' hs = (s.image id).min' (hs.image _) := by
    apply le_antisymm
    · -- Prove s.min' hs ≤ (s.image id).min' (hs.image _)
      exact h_min_s_le_min_image
    · -- Prove (s.image id).min' (hs.image _) ≤ s.min' hs
      exact h_min_image_le_min_s
  
  apply h_main