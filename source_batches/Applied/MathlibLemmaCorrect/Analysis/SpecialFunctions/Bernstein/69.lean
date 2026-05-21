import Mathlib

-- 70. A lemma on approximation of convex functions by Bernstein polynomials
lemma bernsteinApproximation_convex_function
    (f : C(I, ℝ))
    (hconv : ∀ x y t, 0 ≤ t → t ≤ 1 →
      f (⟨t * x + (1 - t) * y, by
        have hx : (x : ℝ) ∈ Set.Icc 0 1 := x.property
        have hy : (y : ℝ) ∈ Set.Icc 0 1 := y.property
        have : 0 ≤ t * x + (1 - t) * y := by
          sorry
        have : (t * x + (1 - t) * y : ℝ) ≤ 1 := by
          sorry
        exact ⟨this.left, this.right⟩⟩) ≤
      t * f x + (1 - t) * f y) :
    ∀ᶠ n in Filter.atTop, Convex ℝ (Set.range (bernsteinApproximation n f)) := by
  sorry
