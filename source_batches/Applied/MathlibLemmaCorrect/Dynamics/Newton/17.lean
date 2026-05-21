import Mathlib

/-- For a quadratic polynomial over a characteristic not 2 field, the Newton map is conjugate to
the squaring map on the projective line. -/
lemma Polynomial.newtonMap_quadratic_conjugate_to_square
    {K : Type*} [Field K] [CharZero K]
    (a b c : K) (hdisc : b^2 - 4 * a * c ≠ 0) :
    ∃ φ : PGL2 K, ∀ x, φ.map_affine (Polynomial.newtonMap (Polynomial.C a * Polynomial.X^2 +
      Polynomial.C b * Polynomial.X + Polynomial.C c) x) =
      (φ.map_affine x)^2 := by
  sorry
