import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 37. Continuity from above for expectations of stopped submartingale
theorem Submartingale.tendsto_expected_stopped_of_decreasing_bounded
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ (n+1) ω ≤ τ n ω)
    (hbdd : ∃ N, ∀ n ω, τ n ω ≤ N) :
    ∃ g, (μ[stoppedValue f (τ n)] ⟶ g) := by
  sorry
