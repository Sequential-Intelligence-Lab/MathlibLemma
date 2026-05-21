import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_add_measure'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ ν : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hμ : Integrable (fun ω ↦ X ω ^ p) μ)
    (hν : Integrable (fun ω ↦ X ω ^ p) ν) :
    ProbabilityTheory.moment X p (μ + ν) =
      ProbabilityTheory.moment X p μ + ProbabilityTheory.moment X p ν := by
  sorry
