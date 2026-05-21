import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ioc_eq_nhdsWithin_Icc_of_mem
    {a b x : ℝ} (hx : x ∈ Ioc a b) (hx' : x ≠ a) :
    𝓝[Set.Ioc a b] x = 𝓝[Set.Icc a b] x := by
  sorry
