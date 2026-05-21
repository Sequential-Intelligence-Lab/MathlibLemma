import Mathlib

open CategoryTheory

-- A generic naturality lemma for a natural transformation between functors.
lemma indToCoind_naturality
    {C D : Type*} [Category C] [Category D]
    (F G : C ⥤ D) (η : F ⟶ G)
    {A B : C} (f : A ⟶ B) :
    F.map f ≫ η.app B = η.app A ≫ G.map f := by
  -- This is exactly the naturality condition of η.
  simpa using (η.naturality f)