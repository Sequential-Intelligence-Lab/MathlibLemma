import Mathlib

lemma Submartingale.upcrossings_finite_ae_of_L1_bdd
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f ℱ μ)
    (hbounded : ∀ n, ∫ ω, |f n ω| ∂μ ≤ C) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry
