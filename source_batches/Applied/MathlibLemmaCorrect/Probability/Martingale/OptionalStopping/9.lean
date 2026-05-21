import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 12. Adaptedness of stopped process for general discrete index type
theorem Adapted.stoppedProcess_of_discrete'
    {ι Ω : Type*} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ι m0} {f : ι → Ω → ℝ}
    (hadp : Adapted 𝒢 f) {τ : Ω → ι}
    (hτ : IsStoppingTime 𝒢 (fun ω => (τ ω : ιᵒᵈ))) :
    Adapted 𝒢 (stoppedProcess f τ) := by
  sorry
