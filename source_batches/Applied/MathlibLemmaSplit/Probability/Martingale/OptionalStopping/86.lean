import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 89. Optional stopping under bounded increments and unbounded τ (statement)
theorem Martingale.optional_stopping_bounded_increments
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hbounded_diff : ∀ n ω, |f (n+1) ω - f n ω| ≤ C)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hfin : ∀ᵐ ω ∂μ, τ ω < ⊤) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry
