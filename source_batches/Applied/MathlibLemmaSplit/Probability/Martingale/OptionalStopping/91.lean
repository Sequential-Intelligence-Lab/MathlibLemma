import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 94. Strong law via martingale convergence (statement)
theorem Martingale.strong_law_via_convergence
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    (hVarBound : ∀ n, ∫ ω, (f n ω)^2 ∂μ ≤ C) :
    ∃ g, f ⟶ g in Measure.ae μ := by
  sorry
