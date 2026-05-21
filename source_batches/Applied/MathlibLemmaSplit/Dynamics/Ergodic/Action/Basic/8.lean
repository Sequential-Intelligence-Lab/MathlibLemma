import Mathlib

/-- Additive product version of `ergodicSMul_prod_of_ergodic`. -/
lemma ergodicVAdd_prod_of_ergodic
    {G₁ G₂ α₁ α₂ : Type*}
    [VAdd G₁ α₁] [VAdd G₂ α₂]
    [MeasurableSpace α₁] [MeasurableSpace α₂]
    (μ₁ : Measure α₁) (μ₂ : Measure α₂)
    [ErgodicVAdd G₁ α₁ μ₁] [ErgodicVAdd G₂ α₂ μ₂] :
    ErgodicVAdd (G₁ × G₂) (α₁ × α₂) (μ₁.prod μ₂) := by
  sorry
