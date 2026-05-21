import Mathlib

lemma Lp.memLp_restrict_of_subset {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] {s t : Set α}
    (hst : s ⊆ t) (f : α → E) (hf : MeasureTheory.MemLp f p (μ.restrict t)) :
    MeasureTheory.MemLp f p (μ.restrict s) := by
  sorry
