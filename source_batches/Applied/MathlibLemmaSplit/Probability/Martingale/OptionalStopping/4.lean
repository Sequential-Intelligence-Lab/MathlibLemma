import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 6. Optional stopping for bounded differences martingales with unbounded τ but integrable
theorem Martingale.expected_stoppedValue_eq_of_integrable_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hf : Martingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hint_stopped : Integrable (stoppedValue f τ) μ) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry

-- 7. Stopped process of a martingale is a martingale
protected theorem Martingale.stoppedProcess
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (h : Martingale f 𝒢 μ) {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    Martingale (stoppedProcess f τ) 𝒢 μ := by
  sorry
