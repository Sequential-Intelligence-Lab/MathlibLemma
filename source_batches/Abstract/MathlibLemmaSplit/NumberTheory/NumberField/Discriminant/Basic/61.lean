import Mathlib

/-- A monotonicity property for `rankOfDiscrBdd` as a function of `N`. -/
lemma rankOfDiscrBdd_mono {N M : ℕ} (hNM : N ≤ M) :
    hermiteTheorem.rankOfDiscrBdd N ≤ hermiteTheorem.rankOfDiscrBdd M := by
  sorry
