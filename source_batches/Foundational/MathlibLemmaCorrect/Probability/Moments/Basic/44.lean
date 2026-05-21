import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_zero_of_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω}
    (hX : ¬ Integrable (fun ω ↦ (X ω - μ[X]) ^ p) μ) :
    ProbabilityTheory.centralMoment X p μ = 0 := by
  sorry

/-! ### Brainstormed lemmas about `mgf` basic properties -/
