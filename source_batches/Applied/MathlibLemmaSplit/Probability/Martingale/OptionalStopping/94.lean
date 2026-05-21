import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 97. Optional stopping for continuous-time approximation (step processes) (statement)
theorem optional_stopping_step_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {f : ℕ → Ω → ℝ}
    {τ : Ω → ℕ∞} :
    True := by
  sorry
