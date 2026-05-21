import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_of_image_subtype_val [Bornology α] {s : Set α}
    (hs : IsBounded (Subtype.val '' (univ : Set {x // x ∈ s}))) :
    IsBounded s := by
  have h1 : Subtype.val '' (univ : Set {x // x ∈ s}) = s := by
    ext x
    constructor
    · -- Assume x ∈ Subtype.val '' univ
      rintro ⟨y, hy, rfl⟩
      have h3 : (y : α) ∈ s := y.property
      simpa using h3
    · -- Assume x ∈ s
      intro hx
      refine' ⟨⟨x, hx⟩, ?_, ?_⟩
      · -- Show that ⟨x, hx⟩ ∈ univ
        simp
      · -- Show that Subtype.val ⟨x, hx⟩ = x
        simp
  rw [h1] at hs
  exact hs
