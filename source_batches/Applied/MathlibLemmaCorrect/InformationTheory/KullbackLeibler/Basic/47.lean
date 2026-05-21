import Mathlib

/-- KL divergence is nonincreasing in total mass of the second measure, fixing RN-derivative shape. -/
lemma InformationTheory.klDiv_antitone_mass_right
    {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (g : α → ℝ≥0∞)
    (c₁ c₂ : ℝ≥0∞) (hc : c₁ ≤ c₂) :
    InformationTheory.klDiv μ (c₂ • (Measure.ofDensity μ g))
      ≤ InformationTheory.klDiv μ (c₁ • (Measure.ofDensity μ g)) := by
  sorry
