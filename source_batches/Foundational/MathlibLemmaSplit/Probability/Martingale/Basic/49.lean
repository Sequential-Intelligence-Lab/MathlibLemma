import Mathlib

theorem Supermartingale.integrable_inf_over_range_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) (N : ℕ)
    (hint : ∀ n ≤ N, Integrable (f n) μ) :
    Integrable (fun ω => Finset.inf (Finset.range (N+1)) (fun n => f n ω)) μ := by
  sorry
