import Mathlib

open MeasureTheory
open ProbabilityTheory

/-- If the law of a random variable is ergodic with respect to a group action
on the state space, then the random variable generates a trivial invariant
σ-algebra. (Stub: statement only, no proof.) -/
lemma ergodicSMul_law_trivial_invariant_sigma
    {G Ω α : Type*}
    [SMul G α]
    [MeasurableSpace Ω]
    [MeasurableSpace α]
    [MeasureSpace α]
    (μ : MeasureTheory.Measure Ω)
    {X : Ω → α}
    (hX_meas : Measurable X)
    (ν : MeasureTheory.Measure α)
    (h_erg : ErgodicSMul G α ν) :
    True := by
  sorry