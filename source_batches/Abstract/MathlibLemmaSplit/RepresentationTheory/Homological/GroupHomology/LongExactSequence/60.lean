import Mathlib

lemma groupHomology.δ_H0_injective_of_f_mono
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hf : Mono X.f) :
    Function.Injective (groupHomology.δ hX 1 0 rfl) := by
  sorry
