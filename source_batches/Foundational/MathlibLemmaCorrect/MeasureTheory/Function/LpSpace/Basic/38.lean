import Mathlib

lemma Lp.memLp_neg_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f : α → E} (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (fun x => -f x) p μ := by
  sorry
