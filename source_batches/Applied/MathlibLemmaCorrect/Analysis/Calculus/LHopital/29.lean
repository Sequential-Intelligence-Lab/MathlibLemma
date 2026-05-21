import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Iio_neBot {a x : ℝ} (hx : x ∈ Iio a) :
    (𝓝[Set.Iio a] x).NeBot := by
  sorry
