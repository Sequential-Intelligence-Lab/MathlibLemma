import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_eq_of_sub_eq_zero [Fintype m] [NonUnitalNonAssocRing α]
    (v w : m → α) (h : v - w = 0) :
    v ⬝ᵥ v = v ⬝ᵥ w := by
  have h_v_eq_w : v = w := by
    ext i
    have h₁ : (v - w) i = 0 := by
      rw [h]
      simp
    simp [sub_eq_zero] at h₁ ⊢
    <;> simpa using h₁
  
  have h_main : v ⬝ᵥ v = v ⬝ᵥ w := by
    rw [h_v_eq_w]
    <;>
    simp [h_v_eq_w]
  
  exact h_main