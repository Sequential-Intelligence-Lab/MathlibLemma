import Mathlib

/-- A probability measure on a compact type is tight. -/
lemma ProbabilityMeasure.tight_of_compact
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    ∀ ε : ENNReal, 0 < ε → ∃ K : Set Ω, IsCompact K ∧
      (μ : MeasureTheory.Measure Ω) Kᶜ ≤ ε := by
  intro ε hε
  refine ⟨Set.univ, isCompact_univ, ?_⟩
  -- `μ (univᶜ) = μ ∅ = 0`
  have hμ : (μ : MeasureTheory.Measure Ω) Set.univᶜ = 0 := by
    simp
  -- Thus `μ (univᶜ) ≤ ε` since `0 ≤ ε`.
  simpa [hμ] using (zero_le ε)
