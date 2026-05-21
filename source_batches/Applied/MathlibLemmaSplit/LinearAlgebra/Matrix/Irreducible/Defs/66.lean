import Mathlib

/-- For a primitive nonnegative matrix, the minimal polynomial has a single root of maximal
modulus. -/
lemma Matrix.IsPrimitive.minpoly_unique_max_root
    {n : Type*} {A : Matrix n n ℂ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Complex.re (A i j))) :
    ∃ r : ℂ, IsRoot A.minpoly r ∧
      (∀ s, IsRoot A.minpoly s → Complex.abs s ≤ Complex.abs r) ∧
      (∀ s, IsRoot A.minpoly s → Complex.abs s = Complex.abs r → s = r) := by
  sorry
