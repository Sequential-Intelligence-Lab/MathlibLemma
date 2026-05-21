import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 74. HittingBtwn ≤ n or equals ∞
theorem hittingBtwn_le_or_top
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} :
    ∀ ω, (hittingBtwn f A m n ω : ℕ) ≤ n := by
  sorry
