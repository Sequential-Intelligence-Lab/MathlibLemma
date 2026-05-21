import Mathlib

/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Icc_eq_nhdsWithin_interval
    {a b x : ℝ} (hx : x ∈ Set.Icc a b) :
    nhdsWithin x (Set.Icc a b) = nhdsWithin x (Set.uIcc a b) := by
  -- From `x ∈ Icc a b`, get `a ≤ b`
  rcases hx with ⟨hax, hxb⟩
  have hle : a ≤ b := le_trans hax hxb
  -- When `a ≤ b`, `uIcc a b` is just `Icc a b`
  simpa [Set.uIcc_of_le hle]
