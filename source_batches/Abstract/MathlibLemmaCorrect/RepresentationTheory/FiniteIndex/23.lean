import Mathlib

-- 24. Dimension equality of induced and coinduced representations over a field.
lemma finiteDimensional_ind_eq_coind
    {k G : Type*} [Field k] [Group G] {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [FiniteDimensional k A] :
    FiniteDimensional.finrank k ((Rep.ind S.subtype A)) =
      FiniteDimensional.finrank k ((Rep.coind S.subtype A)) := by
  sorry
