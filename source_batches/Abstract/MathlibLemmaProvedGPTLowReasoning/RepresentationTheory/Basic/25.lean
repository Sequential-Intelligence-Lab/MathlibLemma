import Mathlib

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 26. Fixed points form a submodule
def Representation.fixedSubmodule
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    Submodule k V :=
  { carrier := { v : V | ∀ g : G, ρ g v = v }
    zero_mem' := by
      intro g
      simpa using (ρ g).map_zero
    add_mem' := by
      intro v w hv hw g
      -- hv : ∀ g, ρ g v = v
      -- hw : ∀ g, ρ g w = w
      simpa [hv g, hw g] using (ρ g).map_add v w
    smul_mem' := by
      intro c v hv g
      -- hv : ∀ g, ρ g v = v
      simpa [hv g] using (ρ g).map_smulₛₗ c v }