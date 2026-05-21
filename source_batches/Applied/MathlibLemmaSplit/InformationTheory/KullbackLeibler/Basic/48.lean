import Mathlib

/-- KL divergence between normalized truncations tends to KL divergence of original measures. -/
lemma InformationTheory.tendsto_klDiv_truncation
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (s : ℕ → Set α) (hmono : Monotone s) (hUnion : (⋃ n, s n) = Set.univ)
    (hposμ : ∀ n, μ (s n) ≠ 0) (hposν : ∀ n, ν (s n) ≠ 0) :
    Tendsto (fun n ↦
      InformationTheory.klDiv
        ((μ (s n))⁻¹ • μ.restrict (s n))
        ((ν (s n))⁻¹ • ν.restrict (s n))).toReal
      atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry
