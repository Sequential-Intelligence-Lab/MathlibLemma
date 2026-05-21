import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Icc_eq_nhdsWithin_Iio_of_lt
    {a b x : ℝ} (hxa : x ≤ a) (hbx : x < b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.Iio b] x := by
  sorry
