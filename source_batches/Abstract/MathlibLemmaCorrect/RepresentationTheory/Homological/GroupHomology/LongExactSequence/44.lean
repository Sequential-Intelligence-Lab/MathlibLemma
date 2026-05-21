import Mathlib

lemma groupHomology.δ_homologySequence_eq
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      (HomologicalComplex.HomologySequence.δ
        (groupHomology.map_chainsFunctor_shortExact hX) (n + 1) n (by simp)) := by
  sorry
