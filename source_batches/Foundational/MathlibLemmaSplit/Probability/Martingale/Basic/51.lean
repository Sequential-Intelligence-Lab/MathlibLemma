import Mathlib

theorem Supermartingale.anti_nat {Ω} {m0 : MeasurableSpace Ω}
    {μ : Measure Ω} {𝒢 : Filtration ℕ m0}
    {f g : ℕ → Ω → ℝ} (hf : Supermartingale f 𝒢 μ) (hg : Supermartingale g 𝒢 μ)
    (hanti : ∀ n, g n ≤ᵐ[μ] f n) :
    Supermartingale (fun n ω => min (f n ω) (g n ω)) 𝒢 μ := by
  sorry
