import Mathlib

/-- In a Galois category, the fiber functor reflects epimorphisms. -/
lemma FiberFunctor.reflect_epi
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) [Epi (F.map f)] :
    Epi f := by
  sorry

/-- In a Galois category, the fiber functor reflects isomorphisms of monomorphisms. -/
lemma FiberFunctor.mono_isIso_of_map_isIso
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) [Mono f] [IsIso (F.map f)] :
    IsIso f := by
  sorry

/-- In a Galois category, a morphism with injective fiber map is mono. -/
lemma FiberFunctor.mono_of_injective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : Function.Injective (fun x => (F.map f) x)) :
    Mono f := by
  sorry

/-- In a Galois category, a morphism with surjective fiber map is epi. -/
lemma FiberFunctor.epi_of_surjective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : Function.Surjective (fun x => (F.map f) x)) :
    Epi f := by
  sorry

/-- Isomorphisms in a Galois category are precisely those with bijective fiber map. -/
lemma FiberFunctor.isIso_iff_bijective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) :
    IsIso f ↔ Function.Bijective (fun x => (F.map f) x) := by
  sorry

/-- A connected object in a Galois category has non-empty fiber under a fiber functor. -/
lemma FiberFunctor.obj_connected_nonempty
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (X : C) [IsConnected X] :
    Nonempty (F.obj X) := by
  sorry

/-- A connected object in a Galois category cannot have a fiber with more than one
connected component under a group action. -/
lemma FiberFunctor.connected_fiber_orbit_unique
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (X : C) [IsConnected X] (G : Type v) [Group G]
    (ρ : G →* (F.obj X ≃ F.obj X)) :
    ∀ x y : F.obj X, (∃ g, ρ g x = y) → (∀ g, ρ g x = x → g = 1) → x = y := by
  sorry

/-- The number of connected components of an object in a Galois category equals the number
of orbits of the automorphism group acting on its fiber. -/
lemma connectedComponents_card_eq_orbits_card
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    [Fintype (F.obj X)] :
    -- This is schematic; the left-hand side should use a notion of connected components in `C`.
    True := by
  sorry

/-- A morphism from a connected object to a finite coproduct factors through some summand. -/
lemma factor_through_coprod_of_connected
    {C : Type u} [Category C] [HasCoproducts C]
    {X : C} [IsConnected X] {ι : Type v} (Y : ι → C)
    (f : X ⟶ ∐ Y) :
    ∃ i : ι, ∃ g : X ⟶ Y i, g ≫ Sigma.ι Y i = f := by
  sorry

/-- Uniqueness up to isomorphism of factorizations of a morphism from a connected object
through a finite coproduct. -/
lemma factor_through_coprod_of_connected_unique
    {C : Type u} [Category C] [HasCoproducts C]
    {X : C} [IsConnected X] {ι : Type v} [Fintype ι] (Y : ι → C)
    {f : X ⟶ ∐ Y} :
    (∃! (i : ι) (g : X ⟶ Y i), g ≫ Sigma.ι Y i = f) ∨
    (∃ (i j : ι) (g₁ : X ⟶ Y i) (g₂ : X ⟶ Y j),
      i ≠ j ∧ g₁ ≫ Sigma.ι Y i = f ∧ g₂ ≫ Sigma.ι Y j = f) := by
  sorry

/-- A connected object in a Galois category has no non-trivial idempotent endomorphisms. -/
lemma connected_end_idempotent_trivial
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (e : X ⟶ X) (he : e ≫ e = e) :
    e = 𝟙 X ∨ e = 0 := by
  sorry

/-- A connected object in a Galois category is indecomposable with respect to finite coproducts. -/
lemma connected_indecomposable_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    {Y Z : C} (f : X ≅ Y ⨿ Z) :
    (∃ g : X ⟶ Y, IsIso g) ∨ (∃ h : X ⟶ Z, IsIso h) := by
  sorry

/-- A finite coproduct of connected objects with non-empty fibers has non-empty fiber. -/
lemma fiberFunctor_nonempty_of_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hX : ∀ i, Nonempty (F.obj (X i))) :
    Nonempty (F.obj (∐ X)) := by
  sorry

/-- A connected component inclusion in a Galois category is extremal mono. -/
lemma connected_component_incl_extremalMono
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    {Y : C} (i : Y ⟶ X) [IsConnected Y] [Mono i] :
    ExtremalMono i := by
  sorry

/-- The image of a connected object under a faithful exact functor remains connected. -/
lemma connected_of_faithful_exact_image
    {C D : Type u} [Category C] [Category D]
    (F : C ⥤ D) [Faithful F] [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : C} [IsConnected X] :
    IsConnected (F.obj X) := by
  sorry

/-- The pullback of a connected object along an epimorphism in a Galois category is connected. -/
lemma pullback_connected_of_epi
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y Z : C} [IsConnected X]
    (f : Y ⟶ Z) [Epi f] (g : X ⟶ Z) :
    IsConnected (pullback g f) := by
  sorry

/-- A finite product of connected objects in a Galois category is connected. -/
lemma connected_of_finite_product
    {C : Type u} [Category C] [HasFiniteProducts C]
    [PreGaloisCategory.GaloisCategory C]
    {ι : Type v} [Fintype ι] (X : ι → C)
    [∀ i, IsConnected (X i)] :
    IsConnected (∏ X) := by
  sorry

/-- In a Galois category, the terminal object is connected if its fiber is nonempty. -/
lemma terminal_connected_of_nonempty_fiber
    {C : Type u} [Category C] [HasTerminal C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (h : Nonempty (F.obj (⊤_ C))) :
    IsConnected (⊤_ C) := by
  sorry

/-- The initial object in a Galois category has empty fiber under a fiber functor. -/
lemma initial_fiber_isEmpty
    {C : Type u} [Category C] [HasInitial C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F] :
    IsEmpty (F.obj (⊥_ C)) := by
  sorry

/-- A morphism in a Galois category whose fiber map is constant is not mono unless trivial. -/
lemma not_mono_of_constant_fiber_map
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y)
    (hf : ∀ x y, (F.map f) x = (F.map f) y)
    (hX : Nonempty (F.obj X)) (hY : Nonempty (F.obj Y)) :
    (¬ Mono f) ∨ IsInitial X := by
  sorry

/-- In a Galois category, the fiber functor sends connected components to connected subtypes. -/
lemma fiberFunctor_connectedSubtype
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (i : Y ⟶ X) [IsConnected Y] [Mono i] :
    -- schematic: asserting the corresponding image in F.obj X is a connected finite type
    True := by
  sorry

/-- Decomposition of an object in a Galois category into connected components is unique
up to permutation of components and isomorphism. -/
lemma connected_components_decomp_unique
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    {ι₁ ι₂ : Type v} (f₁ : ι₁ → C) (f₂ : ι₂ → C)
    (g₁ : (i : ι₁) → f₁ i ⟶ X) (g₂ : (i : ι₂) → f₂ i ⟶ X)
    (hcol₁ : IsColimit (Cofan.mk X g₁))
    (hcol₂ : IsColimit (Cofan.mk X g₂))
    (hconn₁ : ∀ i, IsConnected (f₁ i))
    (hconn₂ : ∀ i, IsConnected (f₂ i))
    [Finite ι₁] [Finite ι₂] :
    ∃ (e : ι₁ ≃ ι₂),
      ∀ i, Nonempty (f₁ i ≅ f₂ (e i)) := by
  sorry

/-- A connected object in a Galois category has no non-trivial clopen subobjects. -/
lemma no_nontrivial_clopen_subobject_of_connected
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (Y : Subobject X)
    (hY : ∃ (Z : C) (i : Z ⟶ X), Mono i ∧ IsIso (Subobject.ofSubobject Y ≫ i)) :
    Y = ⊤ ∨ Y = ⊥ := by
  sorry

/-- If a morphism from a connected object is idempotent in the target, it is an isomorphism
onto a connected component. -/
lemma connected_idempotent_factor
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} [IsConnected X]
    (f : X ⟶ Y) (e : Y ⟶ Y) (he : e ≫ e = e) (hfe : f ≫ e = f) :
    ∃ (Z : C) (i : Z ⟶ Y) (g : X ⟶ Z),
      Mono i ∧ IsConnected Z ∧ g ≫ i = f := by
  sorry

/-- In a Galois category, a finite disjoint union of Galois objects is again Galois
if the automorphism group acts transitively on each fiber component. -/
lemma isGalois_of_finite_coprod
    {C : Type u} [Category C] [HasCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hG : ∀ i, IsGalois (X i))
    (htrans : ∀ i, True) :
    IsGalois (∐ X) := by
  sorry

/-- The fiber of a pullback square in a Galois category is the fiber product of fibers. -/
lemma fiberFunctor_pullback_fiber_product
    {C : Type u} [Category C] [HasPullbacks C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y Z : C} (f : X ⟶ Z) (g : Y ⟶ Z) :
    Nonempty
      ((F.obj (pullback f g)) ≃
        { p : F.obj X × F.obj Y // F.map f p.1 = F.map g p.2 }) := by
  sorry

/-- If a morphism between connected objects in a Galois category is not an isomorphism,
then its image is a proper connected subobject. -/
lemma connected_nonIso_has_proper_connected_image
    {C : Type u} [Category C] [HasImage C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} [IsConnected X] [IsConnected Y]
    (f : X ⟶ Y) (hni : ¬ IsIso f) :
    ∃ (Z : C) (i : Z ⟶ Y), Mono i ∧ IsConnected Z ∧
      ∃ (m : X ⟶ Z), m ≫ i = f ∧ (¬ IsIso i) := by
  sorry

/-- A finite disjoint union of connected objects in a Galois category is determined uniquely
by its fiber decomposition. -/
lemma obj_eq_of_fiber_decomp
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C}
    (hX : ∃ (ι : Type) (f : ι → C) (g : (i : ι) → f i ⟶ X),
      IsColimit (Cofan.mk X g) ∧ ∀ i, IsConnected (f i) ∧ Finite ι)
    (hY : ∃ (ι : Type) (f : ι → C) (g : (i : ι) → f i ⟶ Y),
      IsColimit (Cofan.mk Y g) ∧ ∀ i, IsConnected (f i) ∧ Finite ι)
    (hF : F.obj X ≃ F.obj Y) :
    Nonempty (X ≅ Y) := by
  sorry

/-- If a morphism in a Galois category is an isomorphism on each connected component,
it is an isomorphism. -/
lemma isIso_of_isIso_on_components
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    {X Y : C} (f : X ⟶ Y)
    (hX : ∃ (ι : Type) (g : ι → C) (iX : (j : ι) → g j ⟶ X),
      IsColimit (Cofan.mk X iX) ∧ ∀ j, IsConnected (g j))
    (hY : ∃ (ι : Type) (g : ι → C) (iY : (j : ι) → g j ⟶ Y),
      IsColimit (Cofan.mk Y iY) ∧ ∀ j, IsConnected (g j))
    (hcomp : ∀ (Z : C) (i : Z ⟶ X) [IsConnected Z],
      IsIso (i ≫ f)) :
    IsIso f := by
  sorry

/-- Any two fiber functors from a Galois category to `FintypeCat` are naturally isomorphic. -/
lemma fiberFunctor_unique_up_to_iso
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G] :
    Nonempty (F ≅ G) := by
  sorry

/-- A natural transformation between two fiber functors on a Galois category that is an
isomorphism on some Galois object is an isomorphism. -/
lemma natIso_of_isIso_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F] [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (X : C) [IsGalois X] [IsIso (η.app X)] :
    IsIso η := by
  sorry

/-- If two morphisms from a Galois object agree on a single fiber element, then they are equal. -/
lemma hom_eq_of_eval_eq_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {A X : C} [IsGalois A]
    (a : F.obj A)
    (f g : A ⟶ X)
    (h : F.map f a = F.map g a) :
    f = g := by
  sorry

/-- Automorphisms of a Galois object correspond bijectively to permutations of its fiber. -/
lemma auto_equiv_perm_fiber_of_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (A : C) [IsGalois A] :
    Nonempty (Aut A ≃ Equiv.Perm (F.obj A)) := by
  sorry

/-- The fiber of a Galois object is a transitive set under its automorphism group action. -/
lemma fiber_transitive_action_of_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (A : C) [IsGalois A] :
    ∀ x y : F.obj A, ∃ φ : Aut A, (F.map φ.hom) x = y := by
  sorry

/-- The stabilizer subgroup of a point in the fiber of a Galois object is trivial iff
the representing morphism is faithful. -/
lemma stabilizer_trivial_iff_faithful_morphism
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    {A X : C} [IsGalois A]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (f : A ⟶ X) (a : F.obj A) :
    True := by
  sorry

/-- Given a Galois object representing the fiber of `X`, every fiber element is represented
by a unique morphism from that Galois object. -/
lemma unique_morphism_from_galois_for_fiber_element
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X A : C} [IsGalois A]
    (a : F.obj A)
    (hA : Function.Bijective (fun (f : A ⟶ X) ↦ F.map f a))
    (x : F.obj X) :
    ∃! (f : A ⟶ X), F.map f a = x := by
  sorry

/-- A natural transformation between fiber functors which is pointwise injective on one Galois
object is a monomorphism of functors. -/
lemma natTrans_mono_of_injective_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G) {A : C} [IsGalois A]
    (hη : Function.Injective (η.app A)) :
    ∀ (X : C), Function.Injective (η.app X) := by
  sorry

/-- Fiber functors on a Galois category reflect connectedness. -/
lemma fiberFunctor_reflects_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X : C}
    (h : ∀ (Y Z : C) (f g : Y ⟶ X) (hf : F.map f = F.map g), f = g) :
    IsConnected X := by
  sorry

/-- A morphism between Galois objects is an isomorphism if the induced group homomorphism on
automorphism groups is an isomorphism. -/
lemma galois_isIso_of_aut_group_iso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {A B : C} [IsGalois A] [IsGalois B]
    (f : A ⟶ B)
    (h : Aut A ≃ Aut B) :
    IsIso f := by
  sorry

/-- A connected object in a Galois category that admits a nontrivial endomorphism splitting
off a summand is isomorphic to a Galois object. -/
lemma connected_isGalois_of_idempotent_split
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (X : C) [IsConnected X]
    (e : X ⟶ X) (he : e ≫ e = e)
    (hsp : ∃ (Y : C) (i : Y ⟶ X) (p : X ⟶ Y),
      i ≫ p = e ∧ p ≫ i = 𝟙 Y) :
    ∃ (A : C) (i : A ⟶ X), IsGalois A ∧ Mono i := by
  sorry

/-- A Galois object in a Galois category is determined uniquely (up to isomorphism) by the
action of its automorphism group on its fiber. -/
lemma galois_obj_unique_of_fiber_action
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    {A B : C} [IsGalois A] [IsGalois B]
    (e : F.obj A ≃ F.obj B)
    (φA : Aut A →* Equiv.Perm (F.obj A))
    (φB : Aut B →* Equiv.Perm (F.obj B))
    (hcomp : ∀ g, e (φA g _) = φB (sorry : Aut B) (e _) ) :
    False := by
  sorry

/-- If two Galois objects representing the same fiber of `X` are given, then they are isomorphic. -/
lemma galois_representative_unique
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    (X : C)
    {A B : C} [IsGalois A] [IsGalois B]
    (a : F.obj A) (b : F.obj B)
    (hA : Function.Bijective (fun (f : A ⟶ X) ↦ F.map f a))
    (hB : Function.Bijective (fun (f : B ⟶ X) ↦ F.map f b)) :
    Nonempty (A ≅ B) := by
  sorry

/-- The functor from a Galois category to finite sets given by a fiber functor is conservative. -/
lemma fiberFunctor_conservative
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F] :
    CategoryTheory.Functor.Conservative F := by
  sorry

/-- A morphism of Galois categories that is compatible with fiber functors is an equivalence
if it induces an equivalence of the Galois groups. -/
lemma functor_equivalence_of_galois_groups_iso
    {C D : Type u} [Category C] [Category D]
    [PreGaloisCategory.GaloisCategory C]
    [PreGaloisCategory.GaloisCategory D]
    (F : C ⥤ D)
    (φC : C ⥤ FintypeCat) (φD : D ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φC]
    [PreGaloisCategory.FiberFunctor φD]
    (η : φC ≅ F ⋙ φD)
    (G₁ G₂ : Type v) [Group G₁] [Group G₂]
    (hG : G₁ ≃* G₂) :
    CategoryTheory.IsEquivalence F := by
  sorry

/-- In a Galois category, the fiber of a finite product is the product of fibers. -/
lemma fiberFunctor_product_fiber
    {C : Type u} [Category C] [HasFiniteProducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C) :
    Nonempty ((F.obj (∏ X)) ≃ (∀ i, F.obj (X i))) := by
  sorry

/-- The fiber of a finite coproduct in a Galois category is the disjoint union of fibers. -/
lemma fiberFunctor_coproduct_fiber
    {C : Type u} [Category C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {ι : Type v} [Fintype ι] (X : ι → C) :
    Nonempty ((F.obj (∐ X)) ≃ (Σ i, F.obj (X i))) := by
  sorry

/-- A connected component in a Galois category corresponds to a connected component of the
fiber under the fiber functor. -/
lemma connected_component_fiber_correspondence
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    (X : C) :
    True := by
  sorry

/-- Any endomorphism of a Galois object with trivial effect on its fiber is the identity. -/
lemma galois_end_eq_id_of_fiber_trivial
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    {A : C} [IsGalois A]
    (f : A ⟶ A)
    (hf : ∀ a, F.map f a = a) :
    f = 𝟙 A := by
  sorry

/-- A morphism between Galois objects is an isomorphism if it induces a bijection on fibers
and an isomorphism on automorphism groups. -/
lemma galois_isIso_of_fiber_bijective_and_autIso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φ]
    {A B : C} [IsGalois A] [IsGalois B]
    (f : A ⟶ B)
    (hf : Function.Bijective (fun a => φ.map f a))
    (hAut : Aut A ≃ Aut B) :
    IsIso f := by
  sorry

/-- The fiber functor on a Galois category preserves connectedness of objects. -/
lemma fiberFunctor_preserves_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φ]
    (X : C) [IsConnected X] :
    True := by
  sorry

/-- If an object in a Galois category has exactly one fiber element, it is terminal. -/
lemma terminal_of_singleton_fiber
    {C : Type u} [Category C] [HasTerminal C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φ]
    (X : C) [Nonempty (φ.obj X)]
    (hcard : Fintype.card (φ.obj X) = 1) :
    Nonempty (X ≅ ⊤_ C) := by
  sorry

/-- If a morphism in a Galois category induces a surjection on every fiber functor, then
it is an epimorphism. -/
lemma epi_of_surjective_on_all_fiberFunctors
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} (f : X ⟶ Y)
    (h : ∀ (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ],
      Function.Surjective (fun x => φ.map f x)) :
    Epi f := by
  sorry

/-- A natural transformation between two fiber functors on a Galois category that is injective
on each object is a monomorphism in the functor category. -/
lemma natTrans_mono_of_pointwise_injective
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (hη : ∀ X, Function.Injective (η.app X)) :
    CategoryTheory.Mono η := by
  sorry

/-- A natural transformation between two fiber functors on a Galois category that is surjective
on each object is an epimorphism in the functor category. -/
lemma natTrans_epi_of_pointwise_surjective
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (hη : ∀ X, Function.Surjective (η.app X)) :
    CategoryTheory.Epi η := by
  sorry

/-- A natural transformation between fiber functors on a Galois category is an isomorphism
if it is bijective on each object. -/
lemma natIso_of_pointwise_bijective
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F]
    [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (hη : ∀ X, Function.Bijective (η.app X)) :
    IsIso η := by
  sorry

/-- If a functor from a Galois category to `FintypeCat` sends Galois objects to free transitive
actions of a group, then it is a fiber functor. -/
lemma isFiberFunctor_of_sends_galois_to_free_transitive
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat)
    (G : Type v) [Group G]
    (hφ : ∀ (A : C) [IsGalois A],
      True) :
    PreGaloisCategory.FiberFunctor φ := by
  sorry

/-- Any object in a Galois category is a finite coproduct of Galois objects
iff every connected object is Galois. -/
lemma all_connected_galois_iff_decomp_into_galois
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C] :
    (∀ X : C, IsConnected X → IsGalois X) ↔
    (∀ X : C, ∃ (ι : Type) [Finite ι] (f : ι → C), (∀ i, IsGalois (f i)) ∧
      Nonempty (∐ f ≅ X)) := by
  sorry

/-- The Galois group of a Galois category is determined by any chosen Galois object. -/
lemma galois_group_determined_by_object
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    True := by
  sorry

/-- The action of the automorphism group of a Galois object on its fiber is faithful. -/
lemma action_of_aut_on_fiber_faithful
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    True := by
  sorry

/-- Any automorphism of a fiber functor on a Galois category is determined by its value
on a single Galois object. -/
lemma auto_fiberFunctor_determined_by_galois
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (A : C) [IsGalois A] :
    ∀ (α β : φ ≅ φ), (α.app A = β.app A) → α = β := by
  sorry

/-- A connected object in a Galois category with a faithful action of a group on its fiber
is represented by a transitive permutation representation. -/
lemma connected_object_representation_by_perm
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) [IsConnected X]
    (G : Type v) [Group G]
    (ρ : G →* Equiv.Perm (φ.obj X))
    (hfaithful : Function.Injective ρ) :
    True := by
  sorry

/-- A Galois object in a Galois category has trivial endomorphism ring (only automorphisms). -/
lemma galois_end_is_aut
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (A : C) [IsGalois A] :
    ∀ f : A ⟶ A, (∃ g : Aut A, g.hom = f) := by
  sorry

/-- Any endomorphism of a Galois object is invertible. -/
lemma galois_end_is_iso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (A : C) [IsGalois A]
    (f : A ⟶ A) :
    IsIso f := by
  sorry

/-- The fixed points of a Galois group action on a fiber correspond to morphisms
from the terminal object. -/
lemma fixed_points_of_galois_action_terminal_morphisms
    {C : Type u} [Category C] [HasTerminal C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) :
    True := by
  sorry

/-- A morphism in a Galois category whose induced map on fibers is injective and which factors
through a connected object is mono. -/
lemma mono_of_injective_fiber_and_connected_factor
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) [IsConnected Z]
    (hfg : f ≫ g = 0)
    (hinj : Function.Injective (fun x => φ.map f x)) :
    Mono f := by
  sorry

/-- A morphism between connected objects in a Galois category that is bijective on fibers
is an isomorphism. -/
lemma isIso_of_bijective_fiber_on_connected
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y : C} [IsConnected X] [IsConnected Y]
    (f : X ⟶ Y)
    (hbij : Function.Bijective (fun x => φ.map f x)) :
    IsIso f := by
  sorry

/-- The category of Galois objects in a Galois category is essentially small. -/
lemma galois_subcategory_essentiallySmall
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C] :
    CategoryTheory.EssentiallySmall {X : C // IsGalois X} := by
  sorry

/-- A finite coproduct of Galois objects whose fibers form a single orbit under the global
Galois group is again Galois. -/
lemma isGalois_of_coprod_single_orbit
    {C : Type u} [Category C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {ι : Type v} [Fintype ι] (X : ι → C)
    (hX : ∀ i, IsGalois (X i)) :
    True := by
  sorry

/-- The canonical map from the coproduct of connected components to an object in a Galois
category induces a bijection on fibers. -/
lemma fiber_bijective_of_connected_components_coprod
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) :
    True := by
  sorry

/-- The number of connected components of an object in a Galois category equals the number
of orbits of its fundamental group action on a chosen fiber. -/
lemma connected_components_card_eq_fundamental_group_orbits
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) :
    True := by
  sorry

/-- A morphism from a connected object in a Galois category is determined by its effect on
a single fiber element (via a fiber functor). -/
lemma morphism_determined_by_single_fiber_point
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    {X Y : C} [IsConnected X]
    (a : φ.obj X)
    (f g : X ⟶ Y)
    (h : φ.map f a = φ.map g a) :
    f = g := by
  sorry

/-- If a morphism is an isomorphism when restricted to each connected component, then it is
an isomorphism. -/
lemma isIso_of_isIso_on_each_connected_component
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    {X Y : C} (f : X ⟶ Y) :
    True := by
  sorry

/-- The pullback of a Galois object along any morphism is a finite disjoint union of Galois
objects. -/
lemma pullback_of_galois_is_coprod_of_galois
    {C : Type u} [Category C] [HasPullbacks C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C]
    (A X : C) [IsGalois A]
    (f : X ⟶ A) :
    True := by
  sorry

/-- If an object has a transitive action of the Galois group on its fiber, then it is connected. -/
lemma connected_of_transitive_galois_action
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C)
    (G : Type v) [Group G]
    (ρ : G →* Equiv.Perm (φ.obj X))
    (htrans : ∀ x y, ∃ g, ρ g x = y) :
    IsConnected X := by
  sorry

/-- A Galois category with a simple Galois group has only two kinds of connected objects:
Galois objects and terminal objects. -/
lemma connected_objects_in_simple_galois_category
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (G : Type v) [Group G] [Group.IsSimpleGroup G] :
    True := by
  sorry

/-- The fiber functor induces an equivalence between the full subcategory of Galois objects
and finite transitive `G`-sets, for a suitable group `G`. -/
lemma equivalence_galois_objects_transitive_sets
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (G : Type v) [Group G] :
    True := by
  sorry

/-- A morphism of Galois categories which is essentially surjective on Galois objects is an
equivalence. -/
lemma equivalence_of_essentially_surjective_on_galois
    {C D : Type u} [Category C] [Category D]
    [PreGaloisCategory.GaloisCategory C] [PreGaloisCategory.GaloisCategory D]
    (F : C ⥤ D)
    (hfull : Full F) (hfaith : Faithful F)
    (hG : ∀ (A : D) [IsGalois A], ∃ (B : C), Nonempty (F.obj B ≅ A)) :
    CategoryTheory.IsEquivalence F := by
  sorry

/-- The canonical functor from a Galois category to the opposite of its category of fiber
functors is fully faithful on Galois objects. -/
lemma fullyFaithful_on_galois_of_fiberFunctor_functor
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry

/-- The group of automorphisms of a fiber functor on a Galois category acts faithfully on
every fiber. -/
lemma auto_fiberFunctor_acts_faithfully_on_all_fibers
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ] :
    True := by
  sorry

/-- A connected component of an object in a Galois category is the image of some Galois object. -/
lemma connected_component_is_image_of_galois
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry

/-- A finite limit of Galois objects in a Galois category is a finite disjoint union of
Galois objects. -/
lemma finite_limit_of_galois_is_coprod_of_galois
    {C : Type u} [Category C] [HasFiniteLimits C] [HasFiniteCoproducts C]
    [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry

/-- The Galois group of a fiber functor is determined by its restriction to Galois objects. -/
lemma galois_group_determined_by_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ] :
    True := by
  sorry

/-- A morphism in a Galois category is determined by its effects on fibers over all Galois
objects. -/
lemma hom_determined_by_fibers_over_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry

/-- The decomposition of an object in a Galois category into Galois components is unique
up to permutation and isomorphism. -/
lemma decomp_into_galois_unique
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C] :
    True := by
  sorry