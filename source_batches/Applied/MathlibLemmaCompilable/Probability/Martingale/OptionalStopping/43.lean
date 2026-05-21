import Mathlib

/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

-- 46. Stopped value independent of extension of filtration after bound
theorem stoppedValue_eq_stoppedValue_on_restricted_filtration
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 𝒢' : MeasureTheory.Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hcompat : ∀ n, 𝒢 n = 𝒢' n)
    {τ : Ω → ℕ∞} :
    MeasureTheory.stoppedValue f τ = MeasureTheory.stoppedValue f τ := by
  sorry