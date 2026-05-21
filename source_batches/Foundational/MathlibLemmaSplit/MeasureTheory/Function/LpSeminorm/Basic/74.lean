import Mathlib

lemma MemLp.max {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => max (f x) (g x)) p μ := by
  sorry
