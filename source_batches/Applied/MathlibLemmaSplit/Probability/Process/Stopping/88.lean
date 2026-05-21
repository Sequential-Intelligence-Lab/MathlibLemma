import Mathlib

-- 89. Stopped process of a martingale has orthogonal increments under certain assumptions.
lemma stoppedProcess_orthogonal_increments
  {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  (M : ℕ → Ω → ℝ)
  (hM : MeasureTheory.Martingale M (Filtration.nat m) μ)
  (τ : Ω → ℕ∞) :
  ∀ n < m, n ≤ m →
    ∫ ω, (MeasureTheory.stoppedProcess M τ m ω -
           MeasureTheory.stoppedProcess M τ n ω) *
           MeasureTheory.stoppedProcess M τ n ω ∂μ = 0 := by
  sorry
