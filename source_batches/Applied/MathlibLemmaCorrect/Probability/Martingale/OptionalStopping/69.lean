import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 72. Bounds on expected overshoot of stopping time for bounded submartingale (statement)
theorem Submartingale.expected_overshoot_bound
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∃ K, μ[(fun ω => |f (τ ω).toNat ω|)] ≤ K := by
  sorry
