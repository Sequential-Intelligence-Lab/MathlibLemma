import Mathlib

lemma Submartingale.expectation_upcrossings_tendsto
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (hab : a < b) :
    Tendsto (fun N => μ[upcrossingsBefore a b f N])
      Filter.atTop
      (nhds (∫ ω, (upcrossings a b f ω).toReal ∂μ)) := by
  sorry
