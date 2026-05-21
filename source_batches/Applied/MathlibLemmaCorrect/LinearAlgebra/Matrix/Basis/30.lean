import Mathlib

lemma Basis.toMatrix_rank_le_card_columns
  {ι κ : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) :
  FiniteDimensional.finrank R (Submodule.span R (Set.range v))
    ≤ Fintype.card κ := by
  sorry
