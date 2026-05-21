import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_sub_left [Fintype m] [Ring α]
    (u v w : m → α) :
    (u - v) ⬝ᵥ w = u ⬝ᵥ w - v ⬝ᵥ w := by
  have h1 : (u - v) ⬝ᵥ w = ∑ i : m, (u i - v i) * w i := by
    simp [dotProduct, Pi.sub_apply]
    <;>
    rfl
  
  have h2 : (∑ i : m, (u i - v i) * w i) = ∑ i : m, (u i * w i - v i * w i) := by
    apply Finset.sum_congr rfl
    intro i _
    have h : (u i - v i) * w i = u i * w i - v i * w i := by
      calc
        (u i - v i) * w i = (u i + (-v i)) * w i := by simp [sub_eq_add_neg]
        _ = u i * w i + (-v i) * w i := by
          rw [add_mul]
        _ = u i * w i - v i * w i := by
          have h₁ : (-v i) * w i = -(v i * w i) := by
            simp [mul_neg]
          rw [h₁]
          <;> simp [sub_eq_add_neg]
          <;> ring
          <;> simp_all [add_assoc]
    rw [h]
  
  have h3 : (∑ i : m, (u i * w i - v i * w i)) = (∑ i : m, u i * w i) - ∑ i : m, v i * w i := by
    rw [Finset.sum_sub_distrib]
    <;>
    simp_all [dotProduct]
    <;>
    ring
    <;>
    simp_all [Finset.sum_sub_distrib]
  
  have h4 : (∑ i : m, u i * w i) - ∑ i : m, v i * w i = u ⬝ᵥ w - v ⬝ᵥ w := by
    simp [dotProduct]
    <;>
    rfl
  
  have h_main : (u - v) ⬝ᵥ w = u ⬝ᵥ w - v ⬝ᵥ w := by
    calc
      (u - v) ⬝ᵥ w = ∑ i : m, (u i - v i) * w i := by rw [h1]
      _ = ∑ i : m, (u i * w i - v i * w i) := by rw [h2]
      _ = (∑ i : m, u i * w i) - ∑ i : m, v i * w i := by rw [h3]
      _ = u ⬝ᵥ w - v ⬝ᵥ w := by rw [h4]
  
  exact h_main