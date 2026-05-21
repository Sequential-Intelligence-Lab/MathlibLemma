import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 18. Boundedness in L¹ of a uniformly bounded submartingale
theorem Submartingale.uniform_integrable_of_bdd_by
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hbound : ∃ C, ∀ n ω, |f n ω| ≤ C) :
    UniformIntegrable fun n => f n := by
  sorry
