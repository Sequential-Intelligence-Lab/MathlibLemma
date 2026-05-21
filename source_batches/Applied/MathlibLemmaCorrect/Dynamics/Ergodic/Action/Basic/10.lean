import Mathlib

/-- If the pushforward of a measure under an equivariant map has an ergodic action,
then the original action is ergodic under mild assumptions. -/
lemma ergodicSMul_of_pushforward
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) (f : α → β)
    (hf_meas : Measurable f)
    (hf_equiv : ∀ g x, f (g • x) = g • f x)
    [hμ : SMulInvariantMeasure G α μ]
    [ErgodicSMul G β (Measure.map f μ)]
    (h_surj : ∀ᵐ y ∂(Measure.map f μ), ∃ x, f x = y) :
    ErgodicSMul G α μ := by
  sorry
