import Mathlib

/-- Continuity of KL divergence under dominated convergence of densities. -/
lemma InformationTheory.tendsto_klDiv_of_tendsto_rnDeriv
    {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν]
    (fₙ f : ℕ → α → ℝ)
    (hpos : ∀ n x, 0 ≤ fₙ n x) (hposf : ∀ x, 0 ≤ f x)
    (hconv : ∀ᵐ x ∂ν, Tendsto (fun n ↦ fₙ n x) atTop (𝓝 (f x)))
    (hdom : ∃ g, (∀ x, 0 ≤ g x) ∧
      (∀ n, ∀ᵐ x ∂ν, InformationTheory.klFun (fₙ n x) ≤ g x) ∧
      (∀ᵐ x ∂ν, InformationTheory.klFun (f x) ≤ g x)) :
    Tendsto (fun n ↦
      (InformationTheory.klDiv
        (Measure.ofRealDensity ν (fₙ n))
        ν).toReal) atTop
      (𝓝 (InformationTheory.klDiv (Measure.ofRealDensity ν f) ν).toReal) := by
  sorry
