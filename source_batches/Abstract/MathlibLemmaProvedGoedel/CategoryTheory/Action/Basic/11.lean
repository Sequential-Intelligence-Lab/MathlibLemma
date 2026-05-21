import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma mulAction_smul_conj {V G : Type*} [Group G] [Mul V] [MulAction G V]
    (g h : G) (x : V) :
    (g * h * g⁻¹) • x = g • (h • (g⁻¹ • x)) := by
  have h₁ : (g * h * g⁻¹) • x = (g * (h * g⁻¹)) • x := by
    have h₁₁ : g * h * g⁻¹ = g * (h * g⁻¹) := by
      rw [mul_assoc]
    rw [h₁₁]
    <;>
    simp [mul_assoc]
  
  have h₂ : (g * (h * g⁻¹)) • x = g • ((h * g⁻¹) • x) := by
    rw [mul_smul]
    <;>
    simp [mul_assoc]
  
  have h₃ : (h * g⁻¹) • x = h • (g⁻¹ • x) := by
    rw [mul_smul]
    <;>
    simp [mul_assoc]
  
  have h₄ : (g * h * g⁻¹) • x = g • (h • (g⁻¹ • x)) := by
    calc
      (g * h * g⁻¹) • x = (g * (h * g⁻¹)) • x := by rw [h₁]
      _ = g • ((h * g⁻¹) • x) := by rw [h₂]
      _ = g • (h • (g⁻¹ • x)) := by
        rw [h₃]
        <;>
        simp [mul_assoc]
  
  apply h₄