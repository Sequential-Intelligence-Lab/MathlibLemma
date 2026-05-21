import Mathlib

/-- KL divergence between measure and its convex combination with another measure, bound. -/
lemma InformationTheory.klDiv_convex_combination_le
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (θ : ℝ) (hθ : 0 ≤ θ) (hθ' : θ ≤ 1) :
    InformationTheory.klDiv μ ((θ : ℝ≥0∞) • μ + ((1 - θ) : ℝ≥0∞) • ν)
      ≤ ((1 - θ) : ℝ) * (InformationTheory.klDiv μ ν).toReal := by
  sorry
