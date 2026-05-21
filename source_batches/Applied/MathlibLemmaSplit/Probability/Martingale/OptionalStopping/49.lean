import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 52. Doob's inequality for negative submartingale via absolute value
theorem maximal_ineq_abs
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    {ε : ℝ≥0} (n : ℕ) :
    ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => |f k ω|)} ≤
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => |f k ω|)}, |f n ω| ∂μ) := by
  sorry
