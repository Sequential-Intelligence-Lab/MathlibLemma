import Mathlib

/-- Existence of a nonzero element in a fractional ideal with bounded Minkowski norm. -/
lemma exists_ne_zero_in_ideal_le_minkowski
    (K : Type*) [Field K] [NumberField K]
    (I : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    ∃ a ∈ (I : FractionalIdeal (𝓞 K)⁰ K), a ≠ 0 ∧
      |Algebra.norm ℚ (a : K)| ≤ NumberField.minkowskiBound K I := by
  sorry
