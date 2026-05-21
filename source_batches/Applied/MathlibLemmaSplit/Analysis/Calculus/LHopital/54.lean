import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ioo_eq_nhdsWithin_Ico
    {a b x : ℝ} (hx : x ∈ Ioo a b) :
    𝓝[Set.Ioo a b] x = 𝓝[Set.Ico a b] x := by
  sorry
