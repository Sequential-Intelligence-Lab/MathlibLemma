import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 48. Optional stopping for bounded supermartingale with bounded τ
theorem Supermartingale.expected_stoppedValue_le_expected_at_bound
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Supermartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[stoppedValue f τ] ≥ μ[f N] := by
  sorry
