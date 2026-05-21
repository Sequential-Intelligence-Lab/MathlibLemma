import Mathlib

theorem Submartingale.mul_nonneg_nat [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f ξ : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hnonneg : ∀ n ω, 0 ≤ ξ n ω) :
    Submartingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry
