import Mathlib

lemma groupHomology.δ_H1_surjective_of_g_epi
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hg : Epi X.g) :
    Function.Surjective (groupHomology.δ hX 2 1 rfl) := by
  sorry
