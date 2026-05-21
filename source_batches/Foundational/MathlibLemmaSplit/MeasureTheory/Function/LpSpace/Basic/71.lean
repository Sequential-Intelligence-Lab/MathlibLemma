import Mathlib

lemma Lp.memLp_coe (α E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (f : α → E) p μ := by
  sorry
