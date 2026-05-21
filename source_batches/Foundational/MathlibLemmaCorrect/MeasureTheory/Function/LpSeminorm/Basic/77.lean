import Mathlib

lemma eLpNorm_min_le {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (fun x => min (f x) (g x)) p μ
      ≤ eLpNorm f p μ + eLpNorm g p μ := by
  sorry
