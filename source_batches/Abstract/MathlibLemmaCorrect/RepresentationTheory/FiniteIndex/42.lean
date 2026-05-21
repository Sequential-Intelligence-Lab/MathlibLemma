import Mathlib

-- 43. Equality of trace of an element acting on induced and coinduced representations.
lemma trace_ind_eq_coind
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (g : G) :
    LinearMap.trace k _ ((Rep.indFunctor k S.subtype).obj A).ρ ⟨g, by simp⟩ =
      LinearMap.trace k _ ((Rep.coindFunctor k S.subtype).obj A).ρ ⟨g, by simp⟩ := by
  sorry
