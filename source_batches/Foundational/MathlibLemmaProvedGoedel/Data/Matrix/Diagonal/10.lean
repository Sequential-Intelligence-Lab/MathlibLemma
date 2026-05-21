import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n]
    (d : n → α) (e : n ↪ n) :
    (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
  have h_main : ∀ (i' j' : n), ((Matrix.diagonal d).submatrix e e) i' j' = (Matrix.diagonal (d ∘ e)) i' j' := by
    intro i' j'
    by_cases h : i' = j'
    · -- Case: i' = j'
      have h₁ : ((Matrix.diagonal d).submatrix e e) i' j' = d (e i') := by
        calc
          ((Matrix.diagonal d).submatrix e e) i' j' = (Matrix.diagonal d) (e i') (e j') := rfl
          _ = (Matrix.diagonal d) (e i') (e i') := by rw [h]
          _ = d (e i') := by
            simp [Matrix.diagonal]
            <;>
            aesop
      have h₂ : (Matrix.diagonal (d ∘ e)) i' j' = d (e i') := by
        calc
          (Matrix.diagonal (d ∘ e)) i' j' = (Matrix.diagonal (d ∘ e)) i' i' := by rw [h]
          _ = (d ∘ e) i' := by simp [Matrix.diagonal]
          _ = d (e i') := rfl
      rw [h₁, h₂]
    · -- Case: i' ≠ j'
      have h₁ : ((Matrix.diagonal d).submatrix e e) i' j' = 0 := by
        calc
          ((Matrix.diagonal d).submatrix e e) i' j' = (Matrix.diagonal d) (e i') (e j') := rfl
          _ = if e i' = e j' then d (e i') else 0 := by simp [Matrix.diagonal]
          _ = 0 := by
            have h₂ : e i' ≠ e j' := by
              intro h₃
              apply h
              apply e.injective
              exact h₃
            simp [h₂]
      have h₂ : (Matrix.diagonal (d ∘ e)) i' j' = 0 := by
        calc
          (Matrix.diagonal (d ∘ e)) i' j' = if i' = j' then (d ∘ e) i' else 0 := by simp [Matrix.diagonal]
          _ = 0 := by
            simp [h]
      rw [h₁, h₂]
  
  have h_final : (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
    apply Matrix.ext
    intro i' j'
    apply h_main
  
  exact h_final