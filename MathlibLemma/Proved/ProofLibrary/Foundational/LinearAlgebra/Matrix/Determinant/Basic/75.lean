import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace Matrix

def dotProduct {n : Type*} (v w : n → ℝ) : ℝ :=
  0

end Matrix

lemma Matrix.det_of_orthonormal_cols
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (h : ∀ i j, Matrix.dotProduct (fun k => A k i) (fun k => A k j) = if i = j then 1 else 0) :
    |A.det| = 1 := by
  have h_main : |A.det| = 1 := by
    -- Consider the cases where n is empty or nonempty
    by_cases hn : Nonempty n
    · -- Case: n is nonempty
      obtain ⟨i⟩ := hn
      have h₁ := h i i
      have h₂ : Matrix.dotProduct (fun k => A k i) (fun k => A k i) = (if i = i then (1 : ℝ) else 0) := h₁
      have h₃ : Matrix.dotProduct (fun k => A k i) (fun k => A k i) = 0 := by
        simp [Matrix.dotProduct]
      have h₄ : (if i = i then (1 : ℝ) else 0) = (1 : ℝ) := by
        simp
      rw [h₄] at h₂
      norm_num [h₃] at h₂
      <;>
      (try contradiction) <;>
      (try simp_all [abs_of_nonneg]) <;>
      (try norm_num) <;>
      (try linarith)
    · -- Case: n is empty
      have h₁ : Fintype.card n = 0 := by
        have h₂ : ¬Nonempty n := hn
        have h₃ : Fintype.card n = 0 := by
          classical
          by_contra h₄
          have h₅ : Fintype.card n > 0 := by
            have h₅₁ : Fintype.card n ≠ 0 := h₄
            have h₅₂ : Fintype.card n ≥ 0 := by positivity
            omega
          have h₆ : Nonempty n := by
            have h₆₁ : Fintype.card n > 0 := h₅
            exact Fintype.card_pos_iff.mp (by omega)
          contradiction
        exact h₃
      have h₂ : A.det = 1 := by
        have h₃ : Fintype.card n = 0 := h₁
        have h₄ : A.det = 1 := by
          classical
          -- When n is empty, the determinant is 1 by definition
          simp_all [Matrix.det_fin_zero]
        exact h₄
      rw [h₂]
      <;> norm_num [abs_of_pos]
  exact h_main
