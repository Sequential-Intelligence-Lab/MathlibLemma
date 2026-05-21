import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by 
  simp [dotProduct, Finset.sum, Finset.sum_fin_eq_sum_range, Finset.sum_range_succ]