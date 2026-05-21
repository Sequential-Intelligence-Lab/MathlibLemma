import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 64. Optional stopping under uniform integrability without boundedness (statement)
theorem Martingale.expected_stoppedValue_eq_initial_of_UI
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    μ[stoppedValue f τ] = μ[f 0] := by
  sorry
