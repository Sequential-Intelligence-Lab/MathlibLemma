import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 78. Martingale property for compensated Poisson process (statement)
theorem compensated_poisson_is_martingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {N : ℕ → Ω → ℕ} (hPoi : True) :
    Martingale (fun n ω => (N n ω : ℝ) - n) 𝒢 μ := by
  sorry
