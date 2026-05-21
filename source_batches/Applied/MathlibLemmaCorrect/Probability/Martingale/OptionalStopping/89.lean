import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 92. Optional stopping for nonnegative supermartingale implies decreasing expectations
theorem Supermartingale.expected_mono_in_n
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [SigmaFiniteFiltration μ 𝒢]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Supermartingale f 𝒢 μ) :
    Antitone (fun n => μ[f n]) := by
  sorry
