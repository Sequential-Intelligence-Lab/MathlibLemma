import Mathlib

theorem Supermartingale.mul_nonpos_nat [IsFiniteMeasure μ] {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f ξ : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ)
    (hξ : Adapted 𝒢 fun n => ξ (n+1))
    (hnonpos : ∀ n ω, ξ n ω ≤ 0) :
    Supermartingale (fun n => ∑ k ∈ Finset.range n, ξ (k+1) * (f (k+1) - f k)) 𝒢 μ := by
  sorry
