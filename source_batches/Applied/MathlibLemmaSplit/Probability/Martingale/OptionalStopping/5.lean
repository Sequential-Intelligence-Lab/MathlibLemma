import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 8. Inequality version of Doob maximal for supermartingales (reverse inequality)
theorem maximal_ineq_supermartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} [IsFiniteMeasure μ]
    {f : ℕ → Ω → ℝ} (hsub : Supermartingale f 𝒢 μ)
    (hnonneg : ∀ n, 0 ≤ f n) {ε : ℝ≥0} (n : ℕ) :
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one
          (fun k => f k ω)}, f n ω ∂μ) ≤
      ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f k ω)} := by
  sorry
