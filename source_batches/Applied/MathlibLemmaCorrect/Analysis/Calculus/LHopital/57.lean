import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Icc_eq_nhdsWithin_interval
    {a b x : ℝ} (hx : x ∈ Icc a b) :
    𝓝[Set.Icc a b] x = 𝓝[Set.uIcc a b] x := by
  sorry

/-
  A few measure-theoretic lemmas about derivatives and ratios, for use with L'Hôpital.
-/
