import Mathlib

/-- KL divergence is invariant under relabeling of a finite sample space. -/
lemma InformationTheory.klDiv_discrete_equiv
    {α β : Type*} [Fintype α] [Fintype β]
    (e : α ≃ β)
    (p : α → ℝ≥0∞) (q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      InformationTheory.klDiv
        (Measure.ofDiscrete (fun b ↦ p (e.symm b)))
        (Measure.ofDiscrete (fun b ↦ q (e.symm b))) := by
  sorry
