import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem mulAction_smul_conj {V G : Type*} [Group G] [Mul V] [MulAction G V]
    (g h : G) (x : V) :
    (g * h * g⁻¹) • x = g • (h • (g⁻¹ • x)) := by
  have h1 : (g * h * g⁻¹) • x = (g * h) • (g⁻¹ • x) := by
    rw [show g * h * g⁻¹ = (g * h) * g⁻¹ by ring]
    rw [mul_smul]
  have h2 : (g * h) • (g⁻¹ • x) = g • (h • (g⁻¹ • x)) := by
    rw [mul_smul]
  rw [h1, h2]