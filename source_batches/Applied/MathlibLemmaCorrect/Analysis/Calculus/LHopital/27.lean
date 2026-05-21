import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ioo_neBot {a b x : ℝ} (hx : x ∈ Ioo a b) :
    (𝓝[Set.Ioo a b] x).NeBot := by
  sorry
