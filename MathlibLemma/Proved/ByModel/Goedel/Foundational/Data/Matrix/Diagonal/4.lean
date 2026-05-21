import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_comp_congr
  [Zero α] [DecidableEq n]
  {d : n → α} {e₁ e₂ : m → n}
  (he : ∀ i, e₁ i = e₂ i) :
  (Matrix.diagonal d).submatrix e₁ e₁ = (Matrix.diagonal d).submatrix e₂ e₂ := by
  have h_main : ∀ (i j : m), ((Matrix.diagonal d).submatrix e₁ e₁) i j = ((Matrix.diagonal d).submatrix e₂ e₂) i j := by
    intro i j
    have h₁ : ((Matrix.diagonal d).submatrix e₁ e₁) i j = (Matrix.diagonal d) (e₁ i) (e₁ j) := by
      rfl
    have h₂ : ((Matrix.diagonal d).submatrix e₂ e₂) i j = (Matrix.diagonal d) (e₂ i) (e₂ j) := by
      rfl
    rw [h₁, h₂]
    have h₃ : e₁ i = e₂ i := he i
    have h₄ : e₁ j = e₂ j := he j
    rw [h₃, h₄]
    <;> simp_all
  
  have h_final : (Matrix.diagonal d).submatrix e₁ e₁ = (Matrix.diagonal d).submatrix e₂ e₂ := by
    ext i j
    apply h_main
  
  apply h_final