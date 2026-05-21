import Mathlib

open scoped BigOperators

-- We define a dummy namespace and a placeholder definition so that the lemma type-checks.
namespace StochasticProcess

variable {ι Ω : Type*} [Preorder ι] [InfSet ι]

/-- Placeholder definition for `hittingBtwn` so that the lemma compiles. -/
noncomputable def hittingBtwn (f : ι → Ω → ℝ) (s : Set ℝ) (c N : ι) : ι :=
  N

end StochasticProcess

lemma hittingBtwn_eq_right_of_none_mem
    {ι Ω : Type*} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    (h : ∀ i ω, f i ω ∉ s) (c N : ι) :
    StochasticProcess.hittingBtwn f s c N = N := by
  sorry