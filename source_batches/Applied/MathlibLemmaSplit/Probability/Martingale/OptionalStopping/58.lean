import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 61. Equality of stopped processes for almost surely equal stopping times
theorem stoppedProcess_congr_ae_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {τ π : Ω → ℕ∞}
    (h_ae : ∀ᵐ ω ∂(MeasureTheory.Measure.ofMeasurableSpace m0), τ ω = π ω) :
    stoppedProcess f τ = stoppedProcess f π := by
  sorry
