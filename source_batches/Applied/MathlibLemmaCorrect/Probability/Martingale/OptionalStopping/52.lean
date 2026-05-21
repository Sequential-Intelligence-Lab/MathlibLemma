import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 55. Optional stopping for product of bounded predictable process and martingale (statement)
theorem predictable_mul_martingale_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0}
    {H : ℕ → Ω → ℝ} (hpred : Predictable 𝒢 H)
    {M : ℕ → Ω → ℝ} (hM : Martingale M 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[(∑ k in Finset.range (N+1), H k * (M (k+1) - M k))] =
      0 := by
  sorry
