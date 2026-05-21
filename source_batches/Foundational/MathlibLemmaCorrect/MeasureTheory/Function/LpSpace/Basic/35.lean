import Mathlib

lemma Lp.norm_restrict_le {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    ‖(MeasureTheory.MemLp.restrict (μ := μ) (s := s)
        (MeasureTheory.Lp.memLp f)).toLp _‖ ≤ ‖f‖ := by
  sorry
