import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 41. Stopping time of hitting a closed set is a stopping time
theorem hitting_closed_isStoppingTime
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    {C : Set ℝ} (hC : IsClosed C) :
    IsStoppingTime 𝒢 (fun ω => (hitting f C 0 : ℕ∞)) := by
  sorry
