import Mathlib

/-- KL divergence between two Dirac measures. -/
lemma InformationTheory.klDiv_dirac_dirac
    {α : Type*} [MeasurableSpace α] [TopologicalSpace α] [BorelSpace α]
    (x y : α) :
    InformationTheory.klDiv (Measure.dirac x) (Measure.dirac y) =
      if x = y then 0 else ∞ := by
  sorry
