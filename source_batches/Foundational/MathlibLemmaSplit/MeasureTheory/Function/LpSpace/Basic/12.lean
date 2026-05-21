import Mathlib

lemma Lp.compMeasurePreserving_surjective_of_isomorphism
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    (hbij : Function.Bijective f) :
    Function.Surjective
      (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) f hf) := by
  sorry
