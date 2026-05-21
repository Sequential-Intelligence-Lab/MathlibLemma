import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem trace_add_eq_left_of_isNilpotent
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LT n]
    (U N : Matrix n n R)
    (hN : (∀ i j, i < j → N i j = 0) ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by 
  have h1 : ∀ i : n, N i i = 0 := hN.right
  have h2 : ∀ i : n, (U + N) i i = U i i := by
    intro i
    have h3 : N i i = 0 := h1 i
    simp [Matrix.add_apply, h3]
  simp [Matrix.trace, Finset.sum_congr, h2]