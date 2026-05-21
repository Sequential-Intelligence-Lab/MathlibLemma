import Mathlib

lemma Submartingale.ae_finite_upcrossings
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry
