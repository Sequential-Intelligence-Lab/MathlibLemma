import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_blockId
    {R : Type*} [CommRing R]
    {m n : ℕ} :
    Matrix.trace (1 : Matrix (Fin (m + n)) (Fin (m + n)) R) =
      (m + n : R) := by
  have h₁ : Matrix.trace (1 : Matrix (Fin (m + n)) (Fin (m + n)) R) = ∑ i : Fin (m + n), (1 : R) := by
    simp [Matrix.trace, Matrix.one_apply, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    <;>
    congr <;>
    ext i <;>
    simp [Fin.ext_iff]
    <;>
    aesop
  
  have h₂ : ∑ i : Fin (m + n), (1 : R) = (m + n : R) := by
    simp [Finset.sum_const, nsmul_eq_mul, mul_one]
    <;>
    norm_cast
    <;>
    simp [add_comm]
    <;>
    ring_nf
    <;>
    simp_all [add_comm]
    <;>
    norm_cast
    <;>
    simp [add_comm]
  
  have h₃ : Matrix.trace (1 : Matrix (Fin (m + n)) (Fin (m + n)) R) = (m + n : R) := by
    rw [h₁]
    rw [h₂]
  
  apply h₃