import Mathlib

universe u

open CategoryTheory

lemma Action.Hom.comp_comm
    {V : Type u} [Category.{u} V] {G : Type u} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K) (x : G) :
    M.ρ x ≫ (f ≫ g).hom = (f ≫ g).hom ≫ K.ρ x := by
  -- First prove the statement in terms of f.hom and g.hom
  have h :
      M.ρ x ≫ f.hom ≫ g.hom = f.hom ≫ g.hom ≫ K.ρ x := by
    calc
      M.ρ x ≫ f.hom ≫ g.hom
          = (M.ρ x ≫ f.hom) ≫ g.hom := by
              simp [Category.assoc]
      _   = (f.hom ≫ N.ρ x) ≫ g.hom := by
              -- use the commutativity of f with the action, then postcompose with g.hom
              simpa [Category.assoc] using
                congrArg (fun k => k ≫ g.hom) (f.comm x)
      _   = f.hom ≫ N.ρ x ≫ g.hom := by
              simp [Category.assoc]
      _   = f.hom ≫ (N.ρ x ≫ g.hom) := by
              simp [Category.assoc]
      _   = f.hom ≫ (g.hom ≫ K.ρ x) := by
              -- use the commutativity of g with the action, then precompose with f.hom
              simpa [Category.assoc] using
                congrArg (fun k => f.hom ≫ k) (g.comm x)
      _   = f.hom ≫ g.hom ≫ K.ρ x := by
              simp [Category.assoc]
  -- Now rewrite (f ≫ g).hom in terms of f.hom and g.hom
  simpa [Category.assoc] using h