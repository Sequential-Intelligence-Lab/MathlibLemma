import Mathlib

-- Integrability and measurability lemmas for upcrossings

lemma measurable_upcrossingsBefore'
    {Ω} {m0 : MeasurableSpace Ω}
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Adapted ℱ f) :
    ∀ N, Measurable (upcrossingsBefore a b f N) := by
  sorry
