import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 37. Characterization of irreducible representations via submodules
lemma Representation.irreducible_iff_submodule
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) :
    (∀ (W : Submodule k V),
      (∀ g, W ≤ W.comap (ρ g)) → (W = ⊥ ∨ W = ⊤)) ↔
    True := by
  -- placeholder for an irreducibility notion
  sorry
