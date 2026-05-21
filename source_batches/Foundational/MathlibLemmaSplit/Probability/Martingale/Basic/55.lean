import Mathlib

theorem Martingale.comp_bounded_predictable_nat [IsFiniteMeasure μ]
    {Ω} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} {ξ : ℕ → Ω → ℝ}
    (hf : Martingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hbdd : ∀ n ω, |ξ n ω| ≤ 1) :
    Martingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry
