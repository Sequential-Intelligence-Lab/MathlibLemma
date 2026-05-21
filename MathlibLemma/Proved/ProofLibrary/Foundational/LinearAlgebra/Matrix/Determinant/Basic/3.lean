import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_scalar_add_eq_det {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (Matrix.scalar n (0 : R) + A).det = A.det := by
  have h₁ : (Matrix.scalar n (0 : R) : Matrix n n R) = 0 := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.zero_apply]
    <;>
    split_ifs <;>
    simp_all
  
  have h₂ : (Matrix.scalar n (0 : R) + A).det = (0 + A).det := by
    rw [h₁]
    <;>
    simp [add_assoc]
    <;>
    rfl
  
  have h₃ : (0 : Matrix n n R) + A = A := by
    ext i j
    simp [Matrix.add_apply, Matrix.zero_apply]
    <;>
    simp_all
    <;>
    aesop
  
  have h₄ : (0 + A).det = A.det := by
    rw [show (0 : Matrix n n R) + A = A by exact h₃]
    <;>
    simp
  
  have h₅ : (Matrix.scalar n (0 : R) + A).det = A.det := by
    rw [h₂]
    rw [h₄]
    <;>
    rfl
  
  exact h₅
