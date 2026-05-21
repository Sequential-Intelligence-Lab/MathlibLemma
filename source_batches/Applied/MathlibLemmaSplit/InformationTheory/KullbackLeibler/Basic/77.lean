import Mathlib

/-- KL divergence along stochastic matrix action on discrete distributions is contractive. -/
lemma InformationTheory.klDiv_markov_matrix_le
    {α β : Type*} [Fintype α] [Fintype β]
    (P : α → β → ℝ≥0∞)
    (hrow : ∀ a, ∑ b, P a b = 1)
    (hpos : ∀ a b, 0 ≤ P a b.toReal)
    (p q : α → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete (fun b ↦ ∑ a, p a * P a b))
      (Measure.ofDiscrete (fun b ↦ ∑ a, q a * P a b))
      ≤ InformationTheory.klDiv (Measure.ofDiscrete p) (Measure.ofDiscrete q) := by
  sorry
