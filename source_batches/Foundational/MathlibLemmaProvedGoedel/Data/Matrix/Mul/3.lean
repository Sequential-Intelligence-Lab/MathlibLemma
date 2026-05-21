import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_fin_one [NonUnitalNonAssocSemiring α] (v w : Fin 1 → α) :
    v ⬝ᵥ w = v 0 * w 0 := by
  have h_sum : v ⬝ᵥ w = ∑ i : Fin 1, v i * w i := by
    rfl
  
  have h_fin_one : (∑ i : Fin 1, v i * w i) = v 0 * w 0 := by
    simp [Fin.sum_univ_succ, Fin.val_zero]
    <;> aesop
  
  have h_main : v ⬝ᵥ w = v 0 * w 0 := by
    rw [h_sum]
    rw [h_fin_one]
  
  exact h_main