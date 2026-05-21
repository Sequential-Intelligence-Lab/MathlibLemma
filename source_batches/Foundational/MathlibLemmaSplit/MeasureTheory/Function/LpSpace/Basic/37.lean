import Mathlib

lemma Lp.memLp_sub_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ)
    (hg : MeasureTheory.MemLp g p μ) :
    MeasureTheory.MemLp (fun x => f x - g x) p μ := by
  sorry
