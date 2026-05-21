import Mathlib

/-- KL divergence with respect to counting measure on ℕ as a discrete relative entropy. -/
lemma InformationTheory.klDiv_count_ennreal_nat
    (p q : ℕ → ℝ≥0∞) :
    InformationTheory.klDiv
      (Measure.ofDiscrete p)
      (Measure.ofDiscrete q)
      =
      ∑' n, ENNReal.ofReal (p n.toReal * Real.log (p n.toReal / q n.toReal)) := by
  sorry
