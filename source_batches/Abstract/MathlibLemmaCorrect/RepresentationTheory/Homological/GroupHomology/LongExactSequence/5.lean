import Mathlib

lemma groupHomology.zero_group
    {k : Type _} [CommRing k]
    (M : ModuleCat k) (n : ℕ) :
    groupHomology ((Rep.trivial k (PUnit)).obj M) n ≅
      (if h : n = 0 then M else 0) := by
  sorry
