import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_shear2D (k : ℝ) :
    (Matrix.of fun i j : Fin 2 =>
      if i = 0 ∧ j = 0 then 1
      else if i = 0 ∧ j = 1 then k
      else if i = 1 ∧ j = 0 then 0
      else 1 : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
  have h₁ : (Matrix.of fun i j : Fin 2 => if i = 0 ∧ j = 0 then 1 else if i = 0 ∧ j = 1 then k else if i = 1 ∧ j = 0 then 0 else 1 : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
    -- Compute the determinant using the formula for a 2x2 matrix
    simp [Matrix.det_fin_two, Fin.sum_univ_succ, Fin.val_zero, Fin.val_one]
    -- Simplify the expression by evaluating each matrix entry
    <;>
    (try norm_num) <;>
    (try
      {
        simp [Fin.forall_fin_two]
        <;>
        norm_num <;>
        aesop
      }) <;>
    (try
      {
        split_ifs <;>
        norm_num <;>
        simp_all (config := {decide := true}) <;>
        ring_nf <;>
        norm_num <;>
        linarith
      })
    <;>
    (try
      {
        simp_all [Fin.forall_fin_two]
        <;>
        norm_num
        <;>
        aesop
      })
    <;>
    (try
      {
        norm_num at *
        <;>
        aesop
      })
    <;>
    (try
      {
        simp_all [Fin.forall_fin_two]
        <;>
        norm_num
        <;>
        aesop
      })
    <;>
    (try
      {
        norm_num at *
        <;>
        aesop
      })
    <;>
    (try
      {
        simp_all [Fin.forall_fin_two]
        <;>
        norm_num
        <;>
        aesop
      })
    <;>
    (try
      {
        norm_num at *
        <;>
        aesop
      })
  -- The final result follows directly from the computation above
  exact h₁
