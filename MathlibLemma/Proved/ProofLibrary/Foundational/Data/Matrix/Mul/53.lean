import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma vecMul_stdBasis [NonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) :
    Matrix.vecMul (Pi.single i 1 : m → α) A = A.row i := by
  have h_main : ∀ (j : n), (Matrix.vecMul (Pi.single i 1 : m → α) A) j = A i j := by
    intro j
    simp [Matrix.vecMul, Pi.single_apply, Finset.sum_ite_eq']
    <;>
    simp_all [Finset.sum_ite_eq', Finset.mem_univ, ite_eq_left_iff]
    <;>
    aesop
  
  have h_final : Matrix.vecMul (Pi.single i 1 : m → α) A = A.row i := by
    ext j
    rw [h_main j]
    <;> simp [Matrix.row_apply]
  
  exact h_final
