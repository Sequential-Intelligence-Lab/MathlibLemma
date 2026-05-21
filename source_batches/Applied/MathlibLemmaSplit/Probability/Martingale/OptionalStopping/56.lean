import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 59. Expected stoppedValue monotone in τ for submartingale if τ ≤ π almost surely
theorem Submartingale.expected_stoppedValue_mono_of_ae_le'
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ)
    {τ π : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) (hπ : IsStoppingTime 𝒢 π)
    (hle_ae : ∀ᵐ ω ∂μ, τ ω ≤ π ω)
    {N : ℕ} (hbdd : ∀ ω, max (τ ω) (π ω) ≤ N) :
    μ[stoppedValue f τ] ≤ μ[stoppedValue f π] := by
  sorry
