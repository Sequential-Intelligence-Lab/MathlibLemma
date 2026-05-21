import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_fin_two [NonUnitalNonAssocSemiring α] (v w : Fin 2 → α) :
    v ⬝ᵥ w = v 0 * w 0 + v 1 * w 1 := by
  have h_main : (∑ i : Fin 2, v i * w i) = v 0 * w 0 + v 1 * w 1 := by
    simp [Fin.sum_univ_two]
    <;> ring_nf
    <;> simp [Fin.forall_fin_two]
    <;> ring_nf
  
  calc
    v ⬝ᵥ w = ∑ i : Fin 2, v i * w i := rfl
    _ = v 0 * w 0 + v 1 * w 1 := by rw [h_main]