import Mathlib

-- Interactions with martingales and submartingales

lemma Submartingale.integrable_upcrossingsBefore
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ) :
    ∀ N, Integrable (fun ω => (upcrossingsBefore a b f N ω : ℝ)) μ := by
  sorry
