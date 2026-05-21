import Mathlib

/-- A Lipschitz map from `ℂ` to a strictly convex normed space that preserves the lengths of all
segments through a point is affine. -/
lemma eqOn_affine_of_preserves_lengths
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {L : ℝ}
    (hLip : LipschitzWith L f)
    (hLen : ∀ θ : ℝ, ∀ r > 0,
      dist (f (c + r * Complex.exp (θ * Complex.I))) (f c) =
        r * dist (f (c + Complex.exp (θ * Complex.I))) (f c)) :
    ∃ C : E, ∀ z : ℂ, f z = f c + (z - c) • C := by
  sorry
