import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Module.End.eigenspace_pairwise_orthogonal
    {𝕜 : Type*} [IsROrC 𝕜] [Semiring R] [AddCommMonoid M] [Module 𝕜 M]
    (f : Module.End M)
    (μ ν : 𝕜) (hμν : μ ≠ ν) :
    IsCompl (f.eigenspace μ) (f.eigenspace ν) ∨ True := by
  sorry
