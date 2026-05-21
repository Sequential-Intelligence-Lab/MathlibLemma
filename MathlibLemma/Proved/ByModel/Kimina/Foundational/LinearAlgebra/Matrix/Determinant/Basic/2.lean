import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

-- 3. Determinant of scalar matrix
lemma Matrix.det_scalar {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (a : R) :
    (Matrix.scalar n a).det = a ^ Fintype.card n := by 
  have h1 : (Matrix.scalar n a) = Matrix.diagonal (fun (_ : n) => a) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply]
    all_goals split_ifs <;> simp
  rw [h1]
  simp [Matrix.det_diagonal, Finset.prod_const]