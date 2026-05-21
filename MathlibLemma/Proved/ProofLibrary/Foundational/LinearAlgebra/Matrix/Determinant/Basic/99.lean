import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_cayley_transform
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hA : A.transpose = -A)
    (hI : (1 + A).det ≠ 0) :
    ((1 - A) * (1 + A)⁻¹).det = 1 := by
  have h_transpose : (1 - A).transpose = 1 + A := by
    calc
      (1 - A).transpose = (1 : Matrix n n ℝ).transpose - A.transpose := by
        simp [Matrix.transpose_sub]
      _ = (1 : Matrix n n ℝ) - A.transpose := by simp [Matrix.transpose_one]
      _ = (1 : Matrix n n ℝ) - (-A) := by rw [hA]
      _ = 1 + A := by
        simp [sub_neg_eq_add]
        <;>
        ext i j <;>
        simp [Matrix.add_apply, Matrix.one_apply, Matrix.neg_apply] <;>
        ring
  
  have h_det_eq : (1 - A).det = (1 + A).det := by
    have h1 : (1 - A).det = (1 - A).transpose.det := by
      rw [Matrix.det_transpose]
    rw [h1]
    rw [h_transpose]
    <;>
    simp [Matrix.det_one]
    <;>
    ring_nf
    <;>
    simp_all [Matrix.det_eq_zero_of_card_eq_zero]
    <;>
    aesop
  
  have h_det_inv : ((1 + A)⁻¹).det = (1 + A).det⁻¹ := by
    have h1 : (1 + A).det ≠ 0 := hI
    have h2 : ((1 + A)⁻¹).det = (1 + A).det⁻¹ := by
      rw [Matrix.det_nonsing_inv]
      <;>
      simp_all [h1]
      <;>
      field_simp [h1]
      <;>
      ring_nf
      <;>
      simp_all [Matrix.det_eq_zero_of_card_eq_zero]
      <;>
      aesop
    exact h2
  
  have h_main : ((1 - A) * (1 + A)⁻¹).det = 1 := by
    calc
      ((1 - A) * (1 + A)⁻¹).det = (1 - A).det * ((1 + A)⁻¹).det := by
        rw [Matrix.det_mul]
      _ = (1 - A).det * (1 + A).det⁻¹ := by
        rw [h_det_inv]
      _ = (1 + A).det * (1 + A).det⁻¹ := by
        rw [h_det_eq]
      _ = 1 := by
        have h1 : (1 + A).det ≠ 0 := hI
        field_simp [h1]
        <;>
        ring_nf
        <;>
        simp_all [Matrix.det_eq_zero_of_card_eq_zero]
        <;>
        aesop
  
  exact h_main
