import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 47. Tail σ-algebra of stopped martingale is trivial under some conditions (statement)
theorem Martingale.tail_sigmaAlgebra_trivial_of_uniform_integrable
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f) :
    IsTrivial (⋂ n, 𝒢 n) μ := by
  sorry
