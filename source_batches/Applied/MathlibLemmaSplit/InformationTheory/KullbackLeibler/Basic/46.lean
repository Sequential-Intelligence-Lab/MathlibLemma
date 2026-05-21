import Mathlib

/-- KL divergence is nondecreasing in total mass of the first measure, fixing RN-derivative shape. -/
lemma InformationTheory.klDiv_mono_mass_left
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) (f : α → ℝ≥0∞)
    (c₁ c₂ : ℝ≥0∞) (hc : c₁ ≤ c₂) :
    InformationTheory.klDiv (c₁ • (Measure.ofDensity ν f))
        ν
      ≤ InformationTheory.klDiv (c₂ • (Measure.ofDensity ν f))
        ν := by
  sorry
