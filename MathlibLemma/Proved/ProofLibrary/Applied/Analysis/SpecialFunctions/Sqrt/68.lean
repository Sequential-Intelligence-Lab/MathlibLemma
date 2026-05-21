import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_preimage_Ioi (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
  have h_subset : Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) ⊆ {x | 0 < x ∧ √x ∈ s} := by
    intro x hx
    have h₁ : Real.sqrt x ∈ s ∩ Set.Ioi 0 := by simpa using hx
    have h₂ : Real.sqrt x ∈ s := h₁.1
    have h₃ : Real.sqrt x > 0 := h₁.2
    have h₄ : x > 0 := by
      by_contra h
      have h₅ : x ≤ 0 := by linarith
      have h₆ : Real.sqrt x = 0 := by
        rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
      have h₇ : Real.sqrt x > 0 := h₃
      linarith
    exact ⟨h₄, h₂⟩
  
  have h_superset : {x | 0 < x ∧ √x ∈ s} ⊆ Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) := by
    intro x hx
    have h₁ : 0 < x := hx.1
    have h₂ : √x ∈ s := hx.2
    have h₃ : √x > 0 := Real.sqrt_pos.mpr h₁
    have h₄ : √x ∈ s ∩ Set.Ioi 0 := ⟨h₂, h₃⟩
    have h₅ : x ∈ Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) := by
      simpa using h₄
    exact h₅
  
  have h_main : Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
    apply Set.Subset.antisymm
    · -- Prove the forward inclusion
      exact h_subset
    · -- Prove the backward inclusion
      exact h_superset
  
  exact h_main
