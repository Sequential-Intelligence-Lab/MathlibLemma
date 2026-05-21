import Mathlib

lemma upcrossings_ae_finite_of_martingale_bdd
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ℕ m0} {a b : ℝ}
    {f : ℕ → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hbounded : ∀ n, ∃ C, ∀ᵐ ω ∂μ, |f n ω| ≤ C) :
    ∀ᵐ ω ∂μ, upcrossings a b f ω < ∞ := by
  sorry
