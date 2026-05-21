import Mathlib

/-- Product of two ergodic actions is ergodic for the product group and product
measure. -/
lemma ergodicSMul_prod_of_ergodic
    {G₁ G₂ α₁ α₂ : Type*}
    [SMul G₁ α₁] [SMul G₂ α₂] [MeasurableSpace α₁] [MeasurableSpace α₂]
    (μ₁ : Measure α₁) (μ₂ : Measure α₂)
    [ErgodicSMul G₁ α₁ μ₁] [ErgodicSMul G₂ α₂ μ₂] :
    ErgodicSMul (G₁ × G₂) (α₁ × α₂) (μ₁.prod μ₂) := by
  sorry
