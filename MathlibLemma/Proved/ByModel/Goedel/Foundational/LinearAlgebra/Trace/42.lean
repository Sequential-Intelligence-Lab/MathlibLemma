import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_diagMatrix
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d : ι → R) :
    (Matrix.diagonal d).trace = ∑ i, d i := by
  have h_main : (Matrix.diagonal d).trace = ∑ i : ι, d i := by
    rw [Matrix.trace]
    apply Finset.sum_congr rfl
    intro i _
    simp [Matrix.diagonal]
    <;>
    aesop
  
  exact h_main