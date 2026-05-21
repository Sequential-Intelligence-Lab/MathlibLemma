import Mathlib

/-- A lemma characterizing `rankOfDiscrBdd` as the least integer `D` such that the Hermite
bound for degree `D` exceeds `N`. -/
lemma rankOfDiscrBdd_spec (N : ℕ) :
    (∃ D, D = hermiteTheorem.rankOfDiscrBdd N ∧
      ((D : ℝ) ^ (2 * D)
        / ((4 / Real.pi) ^ (2 * D) * (D.factorial : ℝ) ^ 2) ≥ N)
      ∧ ∀ E < D,
        (E : ℝ) ^ (2 * E)
          / ((4 / Real.pi) ^ (2 * E) * (E.factorial : ℝ) ^ 2) < N) := by
  sorry
