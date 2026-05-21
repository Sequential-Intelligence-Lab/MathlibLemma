import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators

/-- A nontrivial character has nontrivial restriction to any subgroup that is not contained
    in its kernel. -/
lemma MulChar.ne_one_on_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommRing R']
    (χ : MulChar G R') (H : Subgroup G)
    (hχ : χ ≠ 1)
    (hH : ∃ g : H, χ g ≠ 1) :
    (χ.comp H.subtype) ≠ 1 := by
  intro h_comp_eq_one
  obtain ⟨g, hg⟩ := hH
  have h1 : (χ.comp H.subtype) g = 1 := by rw [h_comp_eq_one]; rfl
  have h2 : (χ.comp H.subtype) g = χ g := by rfl
  have h3 : χ g = 1 := h2.symm.trans h1
  exact hg h3