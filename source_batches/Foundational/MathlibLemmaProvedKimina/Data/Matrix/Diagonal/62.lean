import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diagonal_isSymm
    {n : Type _} {α : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsSymm (Matrix.diagonal d) := by
  have h : ∀ i j : n, (Matrix.diagonal d) i j = (Matrix.diagonal d) j i := by
    intro i j
    by_cases h_eq : i = j
    · -- Case i = j
      rw [h_eq]
      all_goals
        simp [Matrix.diagonal_apply]
    · -- Case i ≠ j
      have h_ineq : i ≠ j := by
        exact h_eq
      have h1 : (Matrix.diagonal d) i j = 0 := by
        simp [Matrix.diagonal_apply, h_ineq]
      have h2 : (Matrix.diagonal d) j i = 0 := by
        have h_ineq2 : j ≠ i := by
          intro h_eq2
          have h_contra : i = j := by
            have h_eq3 : j = i := by exact h_eq2
            have : i = j := by 
              rw [show j = i by exact h_eq3]
            tauto
          tauto
        simp [Matrix.diagonal_apply, h_ineq2]
      rw [h1, h2]
  unfold Matrix.IsSymm
  have h_eq : (Matrix.diagonal d).transpose = Matrix.diagonal d := by
    apply Matrix.ext
    intro i j
    have h1 := h i j
    simp [Matrix.transpose_apply] at h1 ⊢
    all_goals try { exact h1.symm }
  exact h_eq