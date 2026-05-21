import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_comp_measurable_equiv
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    (e : MeasurableEquiv Ω Ω') {μ : Measure Ω}
    (X : Ω' → ℝ) :
    ProbabilityTheory.cgf (X ∘ e) μ =
      ProbabilityTheory.cgf X (μ.map e) := by
  sorry
