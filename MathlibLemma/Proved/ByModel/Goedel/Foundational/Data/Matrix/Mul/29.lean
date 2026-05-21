import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_sub_right [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
  have h_main : (∑ i : m, u i * (v i - w i)) = (∑ i : m, (u i * v i - u i * w i)) := by
    apply Finset.sum_congr rfl
    intro i _
    have h₁ : u i * (v i - w i) = u i * v i - u i * w i := by
      rw [mul_sub]
    rw [h₁]
    <;> simp [sub_mul]
  
  have h_sum_sub : (∑ i : m, (u i * v i - u i * w i)) = (∑ i : m, u i * v i) - (∑ i : m, u i * w i) := by
    rw [Finset.sum_sub_distrib]
  
  have h_final : u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
    calc
      u ⬝ᵥ (v - w) = ∑ i : m, u i * (v i - w i) := rfl
      _ = ∑ i : m, (u i * v i - u i * w i) := h_main
      _ = (∑ i : m, u i * v i) - (∑ i : m, u i * w i) := h_sum_sub
      _ = u ⬝ᵥ v - u ⬝ᵥ w := by
        rfl
  
  apply h_final