import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

theorem diagonal_ne_zero_iff
    {α n : Type _} [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
  constructor
  · -- Assume Matrix.diagonal d ≠ 0, prove ∃ i, d i ≠ 0
    intro h
    have h2 : ∃ i j, (Matrix.diagonal d) i j ≠ (0 : α) := by
      by_contra h3
      push_neg at h3
      have h_eq : Matrix.diagonal d = (0 : Matrix n n α) := by
        funext i j
        specialize h3 i j
        simpa using h3
      tauto
    rcases h2 with ⟨i, j, hne⟩
    by_cases h_eq : i = j
    · -- i = j
      have h3 : (Matrix.diagonal d) i j = d i := by
        rw [show j = i by tauto]
        simp
      have h4 : d i ≠ (0 : α) := by
        intro h5
        have h6 : (Matrix.diagonal d) i j = (0 : α) := by
          rw [h3]
          exact h5
        tauto
      refine ⟨i, h4⟩
    · -- i ≠ j
      have h3 : (Matrix.diagonal d) i j = (0 : α) := by
        simp [Matrix.diagonal_apply, h_eq]
      exfalso
      rw [h3] at hne
      all_goals try { tauto }
  · -- Assume ∃ i, d i ≠ 0, prove Matrix.diagonal d ≠ 0
    rintro ⟨i, hi⟩
    intro h
    have h1 : (Matrix.diagonal d) i i = (0 : α) := by
      have h2 : (Matrix.diagonal d) = (0 : Matrix n n α) := by
        exact h
      rw [h2]
      simp
    have h3 : (Matrix.diagonal d) i i = d i := by
      simp
    have h4 : d i = (0 : α) := by
      rw [h3] at h1
      exact h1
    have h7 : d i = (0 : α) := h4
    have h8 : d i ≠ (0 : α) := hi
    contradiction