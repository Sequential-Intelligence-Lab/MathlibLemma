import Mathlib

lemma MemLp.min {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => min (f x) (g x)) p μ := by
  sorry
