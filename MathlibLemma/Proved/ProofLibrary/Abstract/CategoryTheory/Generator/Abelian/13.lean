import Mathlib

open CategoryTheory
open CategoryTheory.Limits

/-- In a category with coproducts, projective objects are closed under coproducts. -/
lemma projective_sigma
  {C : Type*} [Category C] [HasCoproducts C]
  {ι : Type*} (X : ι → C) (hX : ∀ i, Projective (X i)) :
  Projective (∐ X) := by
  classical
  -- We construct the `factors` field of `Projective`.
  refine ⟨?_⟩
  intro E Y f e _
  -- For each `i`, use projectivity of `X i` to lift `Sigma.ι X i ≫ f` through `e`.
  have h' : ∀ i, ∃ g : X i ⟶ E, g ≫ e = Sigma.ι X i ≫ f := by
    intro i
    obtain ⟨g, hg⟩ := (hX i).factors (Sigma.ι X i ≫ f) e
    exact ⟨g, hg⟩
  -- Choose a specific family of such lifts.
  choose g hg using h'
  -- Assemble the family into a single morphism from the coproduct.
  refine ⟨Sigma.desc g, ?_⟩
  -- Show that this assembled morphism is indeed a lift of `f`.
  ext i
  simp [Category.assoc, hg i]
