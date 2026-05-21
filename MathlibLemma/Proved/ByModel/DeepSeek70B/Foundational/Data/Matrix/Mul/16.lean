import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
  -- Use the definition of the dot product for vectors in Fin 2
  simp [Fin.sum_univ_succ, mul_add, mul_comm, mul_left_comm, mul_assoc]
  -- Simplify the expression using the properties of the dot product
  <;> rfl