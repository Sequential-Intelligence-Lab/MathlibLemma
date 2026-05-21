import Mathlib

lemma eLpNormEssSup_indicator_eq_of_null_compl {α E}
    [MeasurableSpace α] [ENorm E] {μ : Measure α}
    {f : α → E} {s : Set α} (hμ : μ sᶜ = 0) :
    eLpNormEssSup (s.indicator f) μ = eLpNormEssSup f μ := by
  sorry
