import Mathlib

/-- Ergodicity is preserved under restriction to a conull invariant subset. -/
lemma ergodicSMul_restrict_conull
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s)
    (hs_conull : μ sᶜ = 0) :
    ErgodicSMul G s (μ.restrict s) := by
  sorry
