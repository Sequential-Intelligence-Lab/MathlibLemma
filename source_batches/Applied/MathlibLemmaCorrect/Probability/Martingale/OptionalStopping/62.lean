import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 65. Uniform integrability of stopped martingale if original is UI
theorem UniformIntegrable.stoppedProcess_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    UniformIntegrable (stoppedProcess f τ) := by
  sorry
