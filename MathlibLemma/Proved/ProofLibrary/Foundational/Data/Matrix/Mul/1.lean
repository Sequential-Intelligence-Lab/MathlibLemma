import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_eq_sum_mul [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    v ⬝ᵥ w = ∑ i, v i * w i := by
  have h_main : v ⬝ᵥ w = ∑ i : m, v i * w i := by
    simp [dotProduct]
    <;>
    rfl
  
  have h_final : v ⬝ᵥ w = ∑ i, v i * w i := by
    rw [h_main]
    <;>
    simp [Finset.sum_const]
    <;>
    rfl
  
  apply h_final
