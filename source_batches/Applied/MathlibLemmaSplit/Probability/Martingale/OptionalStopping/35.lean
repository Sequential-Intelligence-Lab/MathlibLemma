import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 38. Expected maximum of martingale bounded by L¹ norm at final time
theorem Martingale.expected_sup_le_L1
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ) (n : ℕ) :
    μ[(fun ω => (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => |f k ω|))] ≤
      CauchySchwarz.C * μ[|f n|] := by
  sorry
