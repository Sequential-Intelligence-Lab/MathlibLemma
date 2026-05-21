import Mathlib

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/

namespace Representation

variable {k G V : Type*} [CommSemiring k] [Group G]
  [AddCommMonoid V] [Module k V]

/-- The submodule of `V` consisting of all fixed vectors for the representation `ρ`. -/
def fixedSubmodule (ρ : Representation k G V) : Submodule k V where
  carrier := { v : V | ∀ g : G, ρ g v = v }
  zero_mem' := by
    intro g
    -- `ρ g` is a linear map, so it preserves zero
    simp
  add_mem' := by
    intro v w hv hw g
    -- use linearity (map_add) and the hypotheses `hv`, `hw`
    simpa [hv g, hw g]
  smul_mem' := by
    intro a v hv g
    -- use linearity (map_smul) and the hypothesis `hv`
    simpa [hv g]

lemma mem_fixedSubmodule_iff
    (ρ : Representation k G V) (v : V) :
    v ∈ ρ.fixedSubmodule ↔ ∀ g : G, ρ g v = v := by
  rfl

end Representation