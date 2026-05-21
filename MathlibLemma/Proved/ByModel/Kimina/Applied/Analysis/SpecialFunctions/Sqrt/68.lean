import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma sqrt_preimage_Ioi (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
  ext x
  simp only [Set.mem_preimage, Set.mem_setOf_eq, Set.mem_inter]
  constructor
  · -- Assume Real.sqrt x ∈ s ∩ Set.Ioi 0, prove 0 < x ∧ √x ∈ s
    intro h
    rcases h with ⟨h1, h2⟩
    have h3 : Real.sqrt x > 0 := by
      simpa using h2
    have hx1 : x > 0 := by
      by_contra h
      push_neg at h
      have h4 : Real.sqrt x = 0 := by
        have h5 : x ≤ 0 := by linarith
        have h6 : Real.sqrt x = 0 := by
          rw [Real.sqrt_eq_zero']
          all_goals nlinarith
        exact h6
      rw [h4] at h3
      all_goals linarith
    have hx2 : Real.sqrt x ∈ s := h1
    have hx4 : √x ∈ s := by
      have h7 : √x = Real.sqrt x := by
        rfl
      rw [h7]
      exact hx2
    exact ⟨by linarith, hx4⟩
  · -- Assume 0 < x ∧ √x ∈ s, prove Real.sqrt x ∈ s ∩ Set.Ioi 0
    rintro ⟨hx1, hx2⟩
    have h1 : Real.sqrt x ∈ s := by
      have h7 : √x = Real.sqrt x := by
        rfl
      have h8 : √x ∈ s := hx2
      rw [h7] at h8
      exact h8
    have h2 : Real.sqrt x > 0 := by
      apply Real.sqrt_pos.mpr
      linarith
    exact ⟨h1, by simpa using h2⟩