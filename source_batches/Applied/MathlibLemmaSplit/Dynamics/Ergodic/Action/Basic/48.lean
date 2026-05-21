import Mathlib

/-- If a measurable map semi-conjugates an ergodic action to another action and
the fibers are almost surely finite, the target action is ergodic. -/
lemma ergodicSMul_of_semiconjugacy_finite_fiber
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) (ν : Measure β)
    [ErgodicSMul G α μ]
    (f : α → β) (hf_meas : Measurable f)
    (hf_semiconj : ∀ g x, f (g • x) = g • f x)
    (hf_push : Measure.map f μ = ν)
    (hf_finite_fiber : ∀ᵐ y ∂ν, (Measure.preimage f {y}).Finite) :
    ErgodicSMul G β ν := by
  sorry
