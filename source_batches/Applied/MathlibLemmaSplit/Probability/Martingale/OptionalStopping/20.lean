import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 23. Stopped submartingale at deterministic time equals original
theorem Submartingale.stoppedValue_const_eq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ) (n : ℕ) :
    stoppedValue f (fun _ => (n : ℕ∞)) = f n := by
  sorry
