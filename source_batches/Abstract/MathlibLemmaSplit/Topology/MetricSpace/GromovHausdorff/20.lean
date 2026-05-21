import Mathlib

/-- If each space in a family of compact metric spaces has diameter at most `C`, then
the diameter function is locally bounded on `GHSpace`. -/
lemma GromovHausdorff.locallyBounded_diam
    (C : ℝ) :
    ∀ᶠ (p : GromovHausdorff.GHSpace) in Filter.cofinite,
      diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) ≤ C ∨
      diam (Set.univ : Set (GromovHausdorff.GHSpace.Rep p)) = 0 := by
  sorry
