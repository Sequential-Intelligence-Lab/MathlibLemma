import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_congr_right [Fintype m] [NonUnitalNonAssocSemiring α]
    {v w w' : m → α}
    (hw : ∀ i, w i = w' i) :
    v ⬝ᵥ w = v ⬝ᵥ w' := by
  have h_sum_eq : (∑ i : m, v i * w i) = ∑ i : m, v i * w' i := by
    apply Finset.sum_congr rfl
    intro i _
    rw [hw i]
    <;> simp [mul_assoc]
  
  have h_main : v ⬝ᵥ w = v ⬝ᵥ w' := by
    calc
      v ⬝ᵥ w = ∑ i : m, v i * w i := rfl
      _ = ∑ i : m, v i * w' i := h_sum_eq
      _ = v ⬝ᵥ w' := rfl
  
  apply h_main
