import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma dotProduct_congr_left [Fintype m] [NonUnitalNonAssocSemiring α]
    {v v' w : m → α}
    (hv : ∀ i, v i = v' i) :
    v ⬝ᵥ w = v' ⬝ᵥ w := by 
  simp only [dotProduct]
  have h_eq : ∀ i : m, v i * w i = v' i * w i := by
    intro i
    have h1 : v i = v' i := hv i
    rw [h1]
  simp_all [Finset.sum_congr]