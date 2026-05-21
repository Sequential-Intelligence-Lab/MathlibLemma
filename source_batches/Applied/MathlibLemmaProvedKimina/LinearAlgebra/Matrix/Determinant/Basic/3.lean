import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 4. Determinant of scalar plus matrix when scalar is zero
lemma Matrix.det_scalar_add_eq_det {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (Matrix.scalar n (0 : R) + A).det = A.det := by
  have h1 : Matrix.scalar n (0 : R) + A = A := by
    have h2 : Matrix.scalar n (0 : R) = (0 : Matrix n n R) := by
      ext i j
      simp [Matrix.scalar, Matrix.diagonal]
      all_goals
        split_ifs <;> simp
    rw [h2]
    all_goals
      simp
  rw [h1]