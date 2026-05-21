import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

open Matrix

lemma diagonal_comp_congr
  [Zero α] [DecidableEq n]
  {d : n → α} {e₁ e₂ : m → n}
  (he : ∀ i, e₁ i = e₂ i) :
  (Matrix.diagonal d).submatrix e₁ e₁ = (Matrix.diagonal d).submatrix e₂ e₂ := by
  funext i j
  have h1 : e₁ i = e₂ i := he i
  have h2 : e₁ j = e₂ j := he j
  simp [Matrix.submatrix_apply, Matrix.diagonal_apply, h1, h2]
  all_goals
    by_cases h : e₁ i = e₁ j
    · -- if e₁ i = e₁ j then e₂ i = e₂ j
      have h3 : e₂ i = e₂ j := by
        have h4 : e₁ i = e₂ i := by omega
        have h5 : e₁ j = e₂ j := by omega
        have h6 : e₁ i = e₁ j := h
        have h7 : e₂ i = e₁ i := by omega
        have h8 : e₁ i = e₁ j := h6
        have h9 : e₁ j = e₂ j := by omega
        rw [show e₂ i = e₁ i by omega]
        rw [show e₁ i = e₁ j by omega]
        rw [show e₁ j = e₂ j by omega]
      simp [h, h3]
      all_goals try omega
    · -- if e₁ i ≠ e₁ j then e₂ i ≠ e₂ j
      have h3 : e₂ i ≠ e₂ j := by
        intro h_eq
        have h4 : e₁ i = e₂ i := by omega
        have h5 : e₁ j = e₂ j := by omega
        have h6 : e₁ i = e₁ j := by
          have h7 : e₁ i = e₂ i := by omega
          have h8 : e₂ i = e₂ j := by omega
          have h9 : e₂ j = e₁ j := by omega
          rw [h7, h8, h9]
        exfalso
        tauto
      simp [h, h3]
