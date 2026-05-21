import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_map
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {Y : Ω' → Ω} {X : Ω → ℝ} {p : ℕ}
    (hY : AEMeasurable Y μ)
    (hX : AEStronglyMeasurable X (μ.map Y)) :
    ProbabilityTheory.centralMoment X p (μ.map Y) =
      ProbabilityTheory.centralMoment (X ∘ Y) p μ := by
  sorry
