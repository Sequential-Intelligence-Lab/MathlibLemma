import Mathlib

-- 61. Quadratic variation of stopped martingale equals stopped quadratic variation.
lemma stopped_quadraticVariation
  {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  (M : ℕ → Ω → ℝ)
  (τ : Ω → ℕ∞) :
  (fun ω => MeasureTheory.stoppedValue (fun n ω => (M (n+1) ω - M n ω)^2) τ ω)
    =
  fun ω => (∑ i ∈ Finset.Ico 0 (τ ω).untopA,
    (M (i+1) ω - M i ω)^2) := by
  sorry
