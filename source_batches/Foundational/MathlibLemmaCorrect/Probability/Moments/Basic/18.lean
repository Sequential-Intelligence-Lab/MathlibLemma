import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_comp_measurable_equiv
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    (e : MeasurableEquiv Ω Ω') {μ : Measure Ω} {p : ℕ} (X : Ω' → ℝ) :
    ProbabilityTheory.moment (X ∘ e) p μ =
      ProbabilityTheory.moment X p (μ.map e) := by
  sorry
