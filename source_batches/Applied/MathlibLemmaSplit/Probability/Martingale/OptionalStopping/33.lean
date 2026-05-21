import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 36. Monotonicity of stopped values with respect to τ
theorem stoppedValue_mono_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω}
    {f : ℕ → Ω → ℝ} {τ π : Ω → ℕ∞}
    (hle : τ ≤ π) (hne_top : ∀ ω, π ω ≠ ⊤) :
    ∀ ω, stoppedValue f τ ω ≤ stoppedValue f π ω := by
  sorry
