import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 79. Optional stopping for compensated Poisson martingale (statement)
theorem compensated_poisson_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {N : ℕ → Ω → ℕ} (hPoi : True)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N0 : ℕ} (hbdd : ∀ ω, τ ω ≤ N0) :
    μ[stoppedValue (fun n ω => (N n ω : ℝ) - n) τ] = 0 := by
  sorry
