import Mathlib

/-- A path of length at least two can be split into three nonempty parts. -/
lemma Quiver.Path.exists_three_way_decomposition
    {V : Type*} [Quiver V] {a b : V}
    (p : Quiver.Path a b) (h : 2 ≤ p.length) :
    ∃ c d : V, ∃ p₁ : Quiver.Path a c,
      ∃ p₂ : Quiver.Path c d,
      ∃ p₃ : Quiver.Path d b,
      0 < p₁.length ∧ 0 < p₂.length ∧ 0 < p₃.length ∧
        p = p₁.comp (p₂.comp p₃) := by
  sorry
