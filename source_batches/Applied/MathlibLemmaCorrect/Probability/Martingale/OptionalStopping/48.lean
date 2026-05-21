import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 51. Monotonicity of expected maximum with index n
theorem expected_sup_mono_in_n
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hnonneg : ∀ n ω, 0 ≤ f n ω) :
    Monotone (fun n => μ[(fun ω => (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => f k ω))]) := by
  sorry
