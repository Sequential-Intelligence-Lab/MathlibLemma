import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 88. Optional stopping uniform bound with exponential moments (Azuma-Hoeffding style statement)
theorem Martingale.azuma_hoeffding_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hbounded_diff : ∀ n ω, |f (n+1) ω - f n ω| ≤ 1)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ {ω | |stoppedValue f τ ω - f 0 ω| ≥ t} ≤
      2 * Real.exp (-t^2 / (2 * N)) := by
  sorry
