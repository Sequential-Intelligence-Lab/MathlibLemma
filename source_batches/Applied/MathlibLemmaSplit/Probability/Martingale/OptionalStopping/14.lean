import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 17. Convergence of stopped martingale with increasing bounded stopping times
theorem Martingale.ae_convergent_stopped_of_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ_stop : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hbdd : ∀ ω, ∃ N, ∀ n, τ n ω ≤ N) :
    ∃ g, (∀ n, (stoppedValue f (τ n)) ⟶ g in Measure.ae μ) := by
  sorry
