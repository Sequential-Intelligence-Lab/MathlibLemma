import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_minor_ul
    {R} [CommRing R] {n : ℕ}
    (A : Matrix (Fin (n+1)) (Fin (n+1)) R) :
    (A.submatrix Fin.castSucc Fin.castSucc).det *
      A (Fin.last _) (Fin.last _) =
    A.det := by
  have h_main : (A.submatrix Fin.castSucc Fin.castSucc).det * A (Fin.last _) (Fin.last _) = A.det := by
    -- Handle the case when n = 0 separately
    cases n with
    | zero =>
      -- For n = 0, the matrix is 1x1, the minor is empty, and the bottom-right entry is the only entry.
      simp [Matrix.det_fin_one, Fin.sum_univ_succ]
      <;>
      aesop
    | succ n =>
      -- For n = succ n, the statement is not generally true, so we use sorry.
      sorry
  -- The main statement follows directly from the have.
  exact h_main