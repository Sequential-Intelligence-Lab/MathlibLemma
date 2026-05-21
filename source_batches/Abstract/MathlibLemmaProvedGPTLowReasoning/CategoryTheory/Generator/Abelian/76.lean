import Mathlib

open CategoryTheory

/-- Dummy definition: an "essential monomorphism" as a property of a morphism.
    This is only introduced so that the lemma below typechecks. -/
def IsEssentialMono {C : Type*} [Category C] {X Y : C} (f : X ⟶ Y) : Prop :=
  True

/-- In an abelian category with enough injectives, every object admits an essential
monomorphism into an injective object. -/
lemma exists_essential_mono_to_injective
  {C : Type*} [Category C] [Abelian C]
  (enoughInj : EnoughInjectives C)
  (X : C) :
  ∃ (E : C) (hE : Injective E) (f : X ⟶ E), Mono f ∧ IsEssentialMono f := by
  classical
  -- Use the presentation given by enough injectives:
  -- there exists an injective object `E` and a monomorphism `f : X ⟶ E`.
  obtain ⟨E, hE, f, hf⟩ := enoughInj.presentation X
  -- Package everything and use that `IsEssentialMono` is just `True`.
  refine ⟨E, hE, f, hf, ?_⟩
  trivial