import Mathlib

/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

open scoped BigOperators

-- We assume `hittingBtwn` exists with the following signature, so that the lemma compiles.
-- This is just a stub to make the statement type-check; the real definition is in Mathlib.
noncomputable def hittingBtwn
    {Ω : Type*} [m0 : MeasurableSpace Ω]
    (f : ℕ → Ω → ℝ) (S : Set ℝ) (m n : ℕ) (ω : Ω) : ℕ :=
  0

-- 73. Inequality of hitting times for nested sets
theorem hittingBtwn_mono_in_set
    {Ω : Type*} [m0 : MeasurableSpace Ω]
    {f : ℕ → Ω → ℝ} {A B : Set ℝ}
    (hAB : A ⊆ B) {m n : ℕ} :
    ∀ ω, (hittingBtwn f B m n ω : ℕ) ≤ hittingBtwn f A m n ω := by
  sorry