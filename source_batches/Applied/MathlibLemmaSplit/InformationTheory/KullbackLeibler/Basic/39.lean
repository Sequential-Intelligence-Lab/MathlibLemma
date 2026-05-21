import Mathlib

/-- Uniform integrability condition sufficient for interchange of limit and KL divergence. -/
lemma InformationTheory.tendsto_klDiv_of_uniformIntegrable
    {α : Type*} [MeasurableSpace α]
    (μₙ νₙ μ ν : ℕ → Measure α)
    (hμ : ∀ n, InformationTheory.IsFiniteMeasure (μₙ n))
    (hν : ∀ n, InformationTheory.IsFiniteMeasure (νₙ n))
    (hconvμ : Tendsto μₙ atTop (𝓝 μ))
    (hconvν : Tendsto νₙ atTop (𝓝 ν))
    (hUI : ∀ ε > 0, ∃ δ > 0, ∀ n, μₙ n {x | |InformationTheory.llr (μₙ n) (νₙ n) x| ≥ δ} ≤ ε) :
    Tendsto (fun n ↦ (InformationTheory.klDiv (μₙ n) (νₙ n)).toReal) atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry
