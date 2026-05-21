import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 87. Time-changed martingale into new filtration is martingale (statement)
theorem Martingale.time_changed_is_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω) :
    Martingale (fun n ω => f (τ n ω).toNat ω) 𝒢 μ := by
  sorry
