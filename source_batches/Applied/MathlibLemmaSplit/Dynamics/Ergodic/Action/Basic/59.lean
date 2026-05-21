import Mathlib

/-- If the action is ergodic and the measure is σ-finite, then for any invariant
measurable set either it is null or its complement is null. -/
lemma ergodicSMul_invariant_measurable_set_null_or_compl_null
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [SigmaFinite μ] [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ sᶜ = 0 := by
  sorry
