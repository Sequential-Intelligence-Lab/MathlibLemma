import Mathlib

/-- If an ergodic action preserves a probability measure, then any invariant
random variable has a degenerate distribution. -/
lemma ergodicSMul_invariant_rv_degenerate
    {G Ω α : Type*} [SMul G Ω] [MeasurableSpace Ω]
    [MeasurableSpace α] (μ : Measure Ω)
    [IsProbabilityMeasure μ] [ErgodicSMul G Ω μ]
    {X : Ω → α} (hX_meas : Measurable X)
    (hX_invar : ∀ g : G, X ∘ (fun ω => g • ω) =ᵐ[μ] X) :
    ∃ a : α, ProbabilityTheory.law X μ = ProbabilityTheory.dirac a := by
  sorry
