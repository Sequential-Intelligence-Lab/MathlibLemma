import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_mul_scalarMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (r : R) :
    ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
  calc ((r • (1 : Matrix n n R))).trace
      = ∑ i : n, (r • (1 : Matrix n n R)) i i := by rfl
      _ = ∑ i : n, r * (1 : Matrix n n R) i i := by simp
      _ = ∑ i : n, r * 1 := by simp [Matrix.one_apply]
      _ = ∑ i : n, r := by simp [mul_one]
      _ = (Fintype.card n) • r := by simp [Finset.sum_const]
      _ = (Fintype.card n : R) * r := by rw [nsmul_eq_mul]