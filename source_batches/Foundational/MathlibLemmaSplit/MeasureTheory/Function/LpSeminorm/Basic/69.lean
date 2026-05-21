import Mathlib

lemma MemLp.bounded_of_support_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞}
    {f : α → E} {s : Set α} (hf : MemLp f p μ)
    (hfs : Function.support f ⊆ s) (hs : μ s < ∞) :
    ∃ C, 0 ≤ C ∧ ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C := by
  sorry
