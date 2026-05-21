import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_id_map
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hX : AEMeasurable X μ) :
    ProbabilityTheory.centralMoment id p (μ.map X) =
      ProbabilityTheory.centralMoment X p μ := by
  sorry
