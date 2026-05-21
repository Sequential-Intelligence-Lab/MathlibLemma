import Mathlib

/-- If a complex differentiable map on an open set preserves all distances, then it is a Euclidean
isometry. -/
lemma isometry_of_isometryOn_univ_complex
    {f : ℂ → ℂ}
    (hDiff : Differentiable ℂ f)
    (hisom : ∀ z w : ℂ, dist (f z) (f w) = dist z w) :
    Isometry f := by
  -- The differentiability hypothesis `hDiff` is not needed for this conclusion.
  -- We use the standard lemma turning pointwise `dist`-preservation into an isometry.
  refine Isometry.of_dist_eq ?_
  intro z w
  exact hisom z w