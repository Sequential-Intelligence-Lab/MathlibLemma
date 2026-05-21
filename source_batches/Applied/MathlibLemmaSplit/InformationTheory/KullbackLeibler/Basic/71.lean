import Mathlib

/-- KL divergence between a measure and its projection onto a sub-sigma-algebra. -/
lemma InformationTheory.klDiv_projection
    {α : Type*} [MeasurableSpace α]
    (m' : MeasurableSpace α) (μ : Measure α)
    [InformationTheory.IsFiniteMeasure μ] :
    InformationTheory.klDiv μ (μ.trim m') =
      ENNReal.ofReal (∫ x, InformationTheory.klFun
        (Measure.rnDeriv (μ.trim m') μ x).toReal ∂μ) := by
  sorry
