import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 32. Maximal inequality for truncated submartingale
theorem maximal_ineq_truncate
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ}
    (hsub : Submartingale f 𝒢 μ) (hnonneg : ∀ n ω, 0 ≤ f n ω)
    {ε : ℝ≥0} (n N : ℕ) (hle : n ≤ N) :
    ε • μ {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
      Finset.nonempty_range_add_one (fun k => f (min k N) ω)} ≤
    ENNReal.ofReal
      (∫ ω in {ω | (ε : ℝ) ≤ (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f (min k N) ω)}, f (min n N) ω ∂μ) := by
  sorry
