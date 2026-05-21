import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ioi_neBot {a x : ℝ} (hx : x ∈ Ioi a) :
    (𝓝[Set.Ioi a] x).NeBot := by
  sorry
