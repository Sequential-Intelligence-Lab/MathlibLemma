import Mathlib

lemma upcrossingStrat_integrable
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ℕ m0} [IsFiniteMeasure μ]
    {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    (hf : Adapted ℱ f) (hinteg : ∀ n, Integrable (f n) μ) :
    ∀ n, Integrable (fun ω => upcrossingStrat a b f N n ω) μ := by
  sorry
