import Mathlib

lemma eLpNorm_indicator_eq_of_null_compl {α E}
    [MeasurableSpace α] [ContinuousENorm E] {μ : Measure α}
    {f : α → E} {s : Set α} {p : ℝ≥0∞} (hμ : μ sᶜ = 0) :
    eLpNorm (s.indicator f) p μ = eLpNorm f p μ := by
  sorry
