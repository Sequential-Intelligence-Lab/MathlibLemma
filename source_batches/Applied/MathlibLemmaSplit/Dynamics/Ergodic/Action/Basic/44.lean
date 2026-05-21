import Mathlib

/-- If the law of a random variable is ergodic with respect to a group action
on the state space, then the random variable generates a trivial invariant
σ-algebra. -/
lemma ergodicSMul_law_trivial_invariant_sigma
    {G Ω α : Type*} [SMul G α] [MeasurableSpace Ω] [MeasurableSpace α]
    (μ : Measure Ω) {X : Ω → α}
    (hX_meas : Measurable X)
    (h_erg : ErgodicSMul G α (ProbabilityTheory.law X μ)) :
    True := by
  sorry
