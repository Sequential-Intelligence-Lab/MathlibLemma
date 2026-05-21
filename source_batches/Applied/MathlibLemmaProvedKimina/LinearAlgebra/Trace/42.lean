import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem LinearMap.trace_diagMatrix
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d : ι → R) :
    (Matrix.diagonal d).trace = ∑ i, d i := by
  simp [Matrix.trace, Matrix.diagonal]
  all_goals
    apply Finset.sum_congr
    · rfl
    · intro i hi
      simp [Matrix.diagonal]