import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 100. Submartingale inequality for terminal time determined by hitting time (statement)
theorem Submartingale.ineq_at_hitting_time
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {A : Set ℝ} (hA : MeasurableSet A)
    {m n : ℕ}
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    (hbdd : ∀ ω, τ ω ≤ n) :
    μ[stoppedValue f τ] ≤ μ[f n] := by
  sorry
