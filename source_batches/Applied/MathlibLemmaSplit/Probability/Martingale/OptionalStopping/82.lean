import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 85. Submartingale inequality for downcrossings (statement)
theorem doob_downcrossing_ineq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {a b : ℝ} (hab : a < b) (N : ℕ) :
    μ[(fun ω => downcrossings f a b N ω : ℝ)] ≤
      (1 / (b - a)) * μ[(fun ω => max (b - f N ω) 0)] := by
  sorry
