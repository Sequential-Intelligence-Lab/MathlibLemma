import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem dotProduct_congr [Fintype m] [NonUnitalNonAssocSemiring α]
    {v v' w w' : m → α}
    (hv : ∀ i, v i = v' i) (hw : ∀ i, w i = w' i) :
    v ⬝ᵥ w = v' ⬝ᵥ w' := by 
  have h1 : ∀ i : m, v i * w i = v' i * w' i := by
    intro i
    have h2 : v i = v' i := hv i
    have h3 : w i = w' i := hw i
    rw [h2, h3]
  simp_all [dotProduct, Finset.sum_congr, h1]