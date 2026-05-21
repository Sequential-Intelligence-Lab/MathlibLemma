import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 68. Doob’s upcrossing inequality (statement)
theorem doob_upcrossing_ineq
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    {a b : ℝ} (hab : a < b) (N : ℕ) :
    μ[(fun ω => upcrossings f a b N ω : ℝ)] ≤
      (1 / (b - a)) * μ[(fun ω => max (f N ω - a) 0)] := by
  sorry
