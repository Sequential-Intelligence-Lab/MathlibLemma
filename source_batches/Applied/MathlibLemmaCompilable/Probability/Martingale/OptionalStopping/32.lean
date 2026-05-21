import Mathlib

/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

open MeasureTheory

-- 35. Relation between stopped process and hitting time for set A
theorem stoppedValue_eq_value_at_hittingBtwn_on_event
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {A : Set ℝ} {m n : ℕ}
    (ω : Ω)
    (hmem : ∃ k, m ≤ k ∧ k ≤ n ∧ f k ω ∈ A) :
    stoppedValue f (fun ω => (hittingBtwn f A m n ω : ℕ)) ω =
      f (hittingBtwn f A m n ω) ω := by
  sorry