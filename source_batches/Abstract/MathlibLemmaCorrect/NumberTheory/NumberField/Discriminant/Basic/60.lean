import Mathlib

/-- A monotonicity property for `boundOfDiscrBdd` as a function of `N`. -/
lemma boundOfDiscrBdd_mono {N M : ℕ} (hNM : N ≤ M) :
    hermiteTheorem.boundOfDiscrBdd N ≤ hermiteTheorem.boundOfDiscrBdd M := by
  sorry
