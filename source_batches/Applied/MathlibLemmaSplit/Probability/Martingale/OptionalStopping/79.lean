import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 82. Optional stopping for bounded harmonic function on Markov chain (statement)
theorem harmonic_markov_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ℕ → Ω → ℝ}
    (hMC : True) {h : ℝ → ℝ}
    (hharm : True) -- placeholder
    {τ : Ω → ℕ∞} {π : Ω → ℕ∞} :
    True := by
  sorry
