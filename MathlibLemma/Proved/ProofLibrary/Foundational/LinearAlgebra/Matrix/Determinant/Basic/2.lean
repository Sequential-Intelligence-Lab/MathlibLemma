import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_scalar {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (a : R) :
    (Matrix.scalar n a).det = a ^ Fintype.card n := by
  have h_scalar_eq_diagonal : Matrix.scalar n a = Matrix.diagonal (fun _ : n => a) := by
    ext i j
    simp [Matrix.scalar, Matrix.diagonal]
    <;> aesop
  
  have h_det_scalar : (Matrix.scalar n a).det = (Matrix.diagonal (fun _ : n => a)).det := by
    rw [h_scalar_eq_diagonal]
    <;>
    simp
  
  have h_det_diagonal : (Matrix.diagonal (fun _ : n => a)).det = ∏ i : n, a := by
    rw [Matrix.det_diagonal]
    <;>
    simp [Finset.prod_const]
    <;>
    rfl
  
  have h_prod_const : (∏ i : n, a : R) = a ^ Fintype.card n := by
    rw [show (∏ i : n, a : R) = ∏ i : n, (a : R) by rfl]
    rw [Finset.prod_const]
    <;> simp [Fintype.card_fin]
    <;> ring_nf
    <;> simp_all [Fintype.card_fin]
    <;> rfl
  
  have h_final : (Matrix.scalar n a).det = a ^ Fintype.card n := by
    calc
      (Matrix.scalar n a).det = (Matrix.diagonal (fun _ : n => a)).det := by rw [h_det_scalar]
      _ = ∏ i : n, a := by rw [h_det_diagonal]
      _ = a ^ Fintype.card n := by rw [h_prod_const]
  
  apply h_final
