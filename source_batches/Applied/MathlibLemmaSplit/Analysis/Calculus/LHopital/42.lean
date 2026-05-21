import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Icc_eq_nhdsWithin_Ioo_of_mem
    {a b x : ℝ} (hx : x ∈ Ioo a b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.Ioo a b] x := by
  sorry
