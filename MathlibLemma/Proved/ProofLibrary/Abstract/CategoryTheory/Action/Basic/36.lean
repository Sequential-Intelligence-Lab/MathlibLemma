import Mathlib

open CategoryTheory

lemma Action.iso_iff_hom_iso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M N : Action V G) :
    Nonempty (M ≅ N) ↔
      ∃ f : M.V ≅ N.V,
        ∀ g : G, M.ρ g ≫ f.hom = f.hom ≫ N.ρ g := by
  constructor
  · -- → direction
    rintro ⟨i⟩
    -- Build the underlying iso of objects in `V`
    refine ⟨
      { hom := i.hom.hom
        , inv := i.inv.hom
        , hom_inv_id := ?_
        , inv_hom_id := ?_ },
      ?_⟩
    · -- hom_inv_id for the underlying iso
      -- Use the identity in the action category and project to `.hom`
      have h := congrArg (fun f : M ⟶ M => f.hom) i.hom_inv_id
      -- Now `simp` to evaluate the `.hom` fields
      simpa using h
    · -- inv_hom_id for the underlying iso
      have h := congrArg (fun f : N ⟶ N => f.hom) i.inv_hom_id
      simpa using h
    · -- Equivariance of the underlying morphism
      intro g
      -- This is exactly the commutativity condition of `i.hom`
      simpa using i.hom.comm g

  · -- ← direction
    rintro ⟨f, hf⟩
    -- First define the forward equivariant morphism
    let homA : M ⟶ N :=
    { hom := f.hom
      , comm := hf }

    -- Now build the commutation condition for the inverse morphism
    have hf' : ∀ g : G, N.ρ g ≫ f.inv = f.inv ≫ M.ρ g := by
      intro g
      -- We prove the symmetric equality for convenience
      symm
      calc
        f.inv ≫ M.ρ g
            = f.inv ≫ M.ρ g ≫ (𝟙 _) := by simp
        _ = f.inv ≫ M.ρ g ≫ (f.hom ≫ f.inv) := by simp
        _ = f.inv ≫ (M.ρ g ≫ f.hom) ≫ f.inv := by
              simp [Category.assoc]
        _ = f.inv ≫ (f.hom ≫ N.ρ g) ≫ f.inv := by
              have h := hf g
              -- apply f.inv on the left and right, then reassociate
              simpa [Category.assoc] using
                congrArg (fun k => f.inv ≫ k ≫ f.inv) h
        _ = (f.inv ≫ f.hom) ≫ N.ρ g ≫ f.inv := by
              simp [Category.assoc]
        _ = N.ρ g ≫ f.inv := by
              simp [Category.assoc]

    -- Define the inverse equivariant morphism
    let invA : N ⟶ M :=
    { hom := f.inv
      , comm := hf' }

    -- Show they are inverse in the action category
    have h₁ : homA ≫ invA = 𝟙 M := by
      ext
      simp [homA, invA]
    have h₂ : invA ≫ homA = 𝟙 N := by
      ext
      simp [homA, invA]

    -- Assemble the isomorphism of actions
    exact ⟨
      { hom := homA
        , inv := invA
        , hom_inv_id := h₁
        , inv_hom_id := h₂ }⟩
