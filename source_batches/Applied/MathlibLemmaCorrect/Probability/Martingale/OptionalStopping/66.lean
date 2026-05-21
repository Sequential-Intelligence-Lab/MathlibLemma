import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 69. Maximal inequality in probability (Kolmogorov inequality style)
theorem maximal_ineq_probability_version
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hL2 : ∀ n, Integrable (fun ω => (f n ω)^2) μ)
    (ε : ℝ) (hε : 0 < ε) (n : ℕ) :
    μ {ω | (Finset.range (n+1)).sup'
        Finset.nonempty_range_add_one (fun k => |f k ω|) ≥ ε} ≤
      (1 / ε^2) * ∫ ω, (f n ω)^2 ∂μ := by
  sorry
