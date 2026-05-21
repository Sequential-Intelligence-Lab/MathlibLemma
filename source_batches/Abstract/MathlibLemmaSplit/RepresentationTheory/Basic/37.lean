import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 38. Representation induced on a complement submodule
lemma Representation.subrepresentation_comap_quotient
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (W : Submodule k V)
    (hW : ∀ g, W ≤ W.comap (ρ g)) :
    ∃ ρ' : Representation k G (V ⧸ W),
      True := by
  sorry
