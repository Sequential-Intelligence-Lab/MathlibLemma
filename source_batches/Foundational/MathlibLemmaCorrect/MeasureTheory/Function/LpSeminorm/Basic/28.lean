import Mathlib

lemma MemLp.sub {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => f x - g x) p μ := by
  sorry
