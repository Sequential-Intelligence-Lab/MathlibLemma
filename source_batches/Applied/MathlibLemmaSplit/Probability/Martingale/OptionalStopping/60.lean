import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 63. Inequality for expected positive part of maximum of submartingale
theorem Submartingale.expected_pos_sup_le
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ)
    (n : ℕ) :
    μ[(fun ω => max (Finset.range (n+1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω) 0)] ≤
    μ[(fun ω => max (f n ω) 0)] := by
  sorry
