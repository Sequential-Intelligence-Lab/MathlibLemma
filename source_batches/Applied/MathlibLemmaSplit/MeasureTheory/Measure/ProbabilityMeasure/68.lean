import Mathlib

/-- A probability measure on a separable Hilbert space is tight. -/
lemma ProbabilityMeasure.tight_hilbert
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [SeparableSpace H] [CompleteSpace H]
    [MeasurableSpace H] [BorelSpace H]
    (μ : MeasureTheory.ProbabilityMeasure H) :
    ∀ ε > (0 : ℝ),
      ∃ K : Set H, IsClosed K ∧ IsBounded K ∧
      (μ : Measure H) Kᶜ ≤ ENNReal.ofReal ε := by
  sorry
