import Mathlib

lemma MemLp.toLp_comp {α β E : Type*} {mα : MeasurableSpace α} {p : ℝ≥0∞}
    {μα : Measure α} [NormedAddCommGroup E]
    {f : α → β} {g : β → E} (hg : MeasureTheory.MemLp g p (Measure.map f μα))
    (h : MeasurePreserving f μα (Measure.map f μα)) :
    (hg.toLp g).compMeasurePreserving f h =
      (hg.comp_measurePreserving h).toLp _ := by
  sorry
