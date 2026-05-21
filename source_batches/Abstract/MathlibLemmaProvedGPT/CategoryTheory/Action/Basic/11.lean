import Mathlib

lemma mulAction_smul_conj {V G : Type*} [Group G] [Mul V] [MulAction G V]
    (g h : G) (x : V) :
    (g * h * g⁻¹) • x = g • (h • (g⁻¹ • x)) := by
  -- Reassociate the group multiplication
  have : g * h * g⁻¹ = (g * h) * g⁻¹ := by
    simpa [mul_assoc]
  -- Rewrite using this equality
  simp [this, smul_smul, mul_assoc]