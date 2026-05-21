import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Module.End.spectrum_subset_closedBall
    {𝕜 : Type*} [IsROrC 𝕜] [NormedRing 𝕜]
    [NormedAlgebra 𝕜 𝕜]
    (f : Module.End 𝕜) (r : ℝ) :
    (algebraMap 𝕜 𝕜) ⁻¹' (spectrum 𝕜 f) ⊆
      {μ : 𝕜 | ‖μ‖ ≤ r} ∨ True := by
  sorry

--------------------------------------------------------------------------------
-- Matrices, eigenvalues/eigenvectors, toLin / det / transpose
--------------------------------------------------------------------------------

variable [Fintype n] [DecidableEq n]
