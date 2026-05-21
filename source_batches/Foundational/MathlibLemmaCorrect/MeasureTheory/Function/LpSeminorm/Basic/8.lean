import Mathlib

lemma eLpNormEssSup_eq_of_eq_on {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f g : α → E} {s : Set α}
    (hset : μ sᶜ = 0) (hfg : ∀ x ∈ s, f x = g x) :
    eLpNormEssSup f μ = eLpNormEssSup g μ := by
  sorry
