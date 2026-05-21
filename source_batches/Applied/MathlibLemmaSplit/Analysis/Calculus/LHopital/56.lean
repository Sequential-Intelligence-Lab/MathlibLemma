import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ico_eq_nhdsWithin_Icc_of_mem
    {a b x : ℝ} (hx : x ∈ Ico a b) (hx' : x ≠ b) :
    𝓝[Set.Ico a b] x = 𝓝[Set.Icc a b] x := by
  sorry
