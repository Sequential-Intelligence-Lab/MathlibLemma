import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 76. Minimality of hittingBtwn: any earlier time is not in set
theorem hittingBtwn_minimal
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} {ω : Ω} :
    ∀ j, m ≤ j → j < hittingBtwn f A m n ω → f j ω ∉ A := by
  sorry
