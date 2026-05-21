import Mathlib

/-- KL divergence between counting measures on finite types equals a discrete KL sum. -/
lemma InformationTheory.klDiv_count_discrete
    {α : Type*} [Fintype α]
    (p q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      ∑ a, ENNReal.ofReal (p a.toReal * Real.log (p a.toReal / q a.toReal)) := by
  sorry
