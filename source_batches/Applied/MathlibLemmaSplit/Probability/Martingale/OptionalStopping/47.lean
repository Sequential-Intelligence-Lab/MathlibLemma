import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 50. Independence preserved by stopping time for independent increments process (statement)
theorem independent_increments_stopped_preserved
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {X : ℕ → Ω → ℝ}
    (hindep : ∀ m n, m < n → Independent (fun ω => X m ω) (fun ω => X n ω))
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∀ n, Independent (fun ω => stoppedValue X τ ω) (fun ω => X n ω) := by
  sorry
