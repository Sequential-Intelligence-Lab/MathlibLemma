import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_eq_zero_of_forall_ne [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (h : ∀ i, v i = 0 ∨ w i = 0) :
    v ⬝ᵥ w = 0 := by
  have h₁ : ∀ i : m, v i * w i = 0 := by
    intro i
    have h₂ : v i = 0 ∨ w i = 0 := h i
    cases h₂ with
    | inl h₂ =>
      -- Case: v i = 0
      have h₃ : v i * w i = 0 := by
        calc
          v i * w i = 0 * w i := by rw [h₂]
          _ = 0 := by simp [zero_mul]
      exact h₃
    | inr h₂ =>
      -- Case: w i = 0
      have h₃ : v i * w i = 0 := by
        calc
          v i * w i = v i * 0 := by rw [h₂]
          _ = 0 := by simp [mul_zero]
      exact h₃
  
  have h₂ : v ⬝ᵥ w = 0 := by
    calc
      v ⬝ᵥ w = ∑ i : m, v i * w i := rfl
      _ = ∑ i : m, 0 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [h₁ i]
      _ = 0 := by
        simp [Finset.sum_const, nsmul_eq_mul, mul_zero]
  
  exact h₂