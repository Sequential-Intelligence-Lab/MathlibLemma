import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 96. Doob’s decomposition unique up to indistinguishability (statement)
theorem doob_decomposition_unique
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {M₁ M₂ A₁ A₂ : ℕ → Ω → ℝ}
    (hdec₁ : True) (hdec₂ : True) :
    (∀ n, (M₁ n + A₁ n) =ᵐ[μ] (M₂ n + A₂ n)) →
      (∀ n, M₁ n =ᵐ[μ] M₂ n) ∧ (∀ n, A₁ n =ᵐ[μ] A₂ n) := by
  sorry
