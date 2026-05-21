import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 53. Hitting time larger than deterministic index implies no hit before
theorem hittingBtwn_gt_iff_not_mem_before
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {A : Set ℝ} {m n : ℕ} {ω : Ω} {k : ℕ} :
    (k < hittingBtwn f A m n ω) ↔ ∀ j, m ≤ j → j ≤ k → f j ω ∉ A := by
  sorry
