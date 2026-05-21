import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 19. Stopped process preserves adaptedness for continuous time filtration mocked as ℕ
theorem Adapted.stoppedProcess_le_of_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ℕ∞}
    (hτ : IsStoppingTime 𝒢 τ)
    (hmono : ∀ n ω, (τ ω).toNat ≤ n → stoppedProcess f τ n ω = f n ω) :
    Adapted 𝒢 (stoppedProcess f τ) := by
  sorry
