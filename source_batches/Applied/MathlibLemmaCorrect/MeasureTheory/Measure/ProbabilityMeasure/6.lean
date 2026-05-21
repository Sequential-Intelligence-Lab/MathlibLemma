import Mathlib

/-- A probability measure cannot assign the same positive mass to infinitely many disjoint
measurable sets. -/
lemma ProbabilityMeasure.not_infinite_disjoint_of_equal_mass
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {ι : Type*} [Infinite ι] {s : ι → Set Ω}
    (hdisj : Pairwise (Disjoint on s))
    (hmeas : ∀ i, MeasurableSet (s i))
    {c : ℝ≥0∞} (hcpos : 0 < c)
    (hμ : ∀ i, (μ : Measure Ω) (s i) = c) :
    False := by
  sorry
