import Mathlib

/-- In an abelian category, if `G` is an injective generator then every object is a subobject
of a product of copies of `G`. -/
lemma exists_mono_to_pi_of_injective_generator
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  (G : C) [Injective G] (hG : IsGenerator G) (X : C) :
  ∃ (ι : Type*) (f : X ⟶ ∏ (fun _ : ι => G)), Mono f := by
  sorry
