import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_matrix_conjSimilarity
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (P A : Matrix n n R) (hP : IsUnit P.det) :
    (P * A * P⁻¹).trace = A.trace := by
  have h1 : (P * A * P⁻¹).trace = (P * (A * P⁻¹)).trace := by
    rw [show P * A * P⁻¹ = P * (A * P⁻¹) by
      rw [Matrix.mul_assoc]
      <;>
      simp [Matrix.mul_assoc]]
    <;>
    rfl
  
  have h2 : (P * (A * P⁻¹)).trace = ((A * P⁻¹) * P).trace := by
    rw [Matrix.trace_mul_comm]
    <;>
    simp [Matrix.mul_assoc]
    <;>
    try simp_all [Matrix.mul_assoc]
    <;>
    try ring_nf
    <;>
    try simp_all [Matrix.mul_assoc]
  
  have h3 : (A * P⁻¹) * P = A := by
    calc
      (A * P⁻¹) * P = A * (P⁻¹ * P) := by
        rw [Matrix.mul_assoc]
      _ = A * 1 := by
        have h : P⁻¹ * P = 1 := by
          rw [Matrix.mul_eq_one_comm]
          <;> simp [hP]
        rw [h]
      _ = A := by simp
  
  have h4 : ((A * P⁻¹) * P).trace = A.trace := by
    rw [h3]
    <;>
    simp [Matrix.trace]
  
  have h_main : (P * A * P⁻¹).trace = A.trace := by
    calc
      (P * A * P⁻¹).trace = (P * (A * P⁻¹)).trace := h1
      _ = ((A * P⁻¹) * P).trace := h2
      _ = A.trace := h4
  
  apply h_main
