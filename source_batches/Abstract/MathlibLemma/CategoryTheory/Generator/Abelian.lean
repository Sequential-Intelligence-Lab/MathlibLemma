import Mathlib

/-- In an abelian category, a separator is a generator. -/
lemma IsSeparator.isGenerator
  {C : Type*} [Category C] [Abelian C] {G : C} (hG : IsSeparator G) :
  IsGenerator G := by
  sorry

/-- In an abelian category, a coseparator is a cogenerator. -/
lemma IsCoseparator.isCogenerator
  {C : Type*} [Category C] [Abelian C] {G : C} (hG : IsCoseparator G) :
  IsCogenerator G := by
  sorry

/-- A generator which is injective is an injective coseparator
in a complete abelian category with enough injectives. -/
lemma IsGenerator.injective_isCoseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  {G : C} (hG : IsGenerator G) [Injective G] :
  IsCoseparator G := by
  sorry

/-- A cogenerator which is projective is a projective separator
in a cocomplete abelian category with enough projectives. -/
lemma IsCogenerator.projective_isSeparator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  {G : C} (hG : IsCogenerator G) [Projective G] :
  IsSeparator G := by
  sorry

/-- An equivalence preserves separators. -/
lemma IsSeparator.of_isIso_map
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F]
  {G : C} (hG : IsSeparator G) :
  IsSeparator (F.obj G) := by
  sorry

/-- An equivalence reflects separators. -/
lemma IsSeparator.of_isIso_inv_map
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F]
  {H : D} (hH : IsSeparator H) :
  IsSeparator ((inv F).obj H) := by
  sorry

/-- A faithful functor reflects separators. -/
lemma IsSeparator.of_reflects
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [Faithful F]
  {G : C} (hG : IsSeparator (F.obj G)) :
  IsSeparator G := by
  sorry

/-- A faithful functor reflects coseparators. -/
lemma IsCoseparator.of_reflects
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [Faithful F]
  {G : C} (hG : IsCoseparator (F.obj G)) :
  IsCoseparator G := by
  sorry

/-- The direct sum of a family of coseparators is a coseparator (under suitable hypotheses). -/
lemma isCoseparator_sigma
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsCoseparator (G i)) :
  IsCoseparator (∐ G) := by
  sorry

/-- The product of a family of separators is a separator (under suitable hypotheses). -/
lemma isSeparator_pi
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsSeparator (G i)) :
  IsSeparator (∏ G) := by
  sorry

/-- In an abelian category with enough injectives, every object admits a monomorphism
into an injective coseparator. -/
lemma exists_mono_to_injective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  (G : C) (hG : IsSeparator G) (X : C) :
  ∃ (E : C) (hE : Injective E) (hC : IsCoseparator E) (f : X ⟶ E), Mono f := by
  sorry

/-- In an abelian category with enough projectives, every object admits an epimorphism
from a projective separator. -/
lemma exists_epi_from_projective_separator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  (G : C) (hG : IsCoseparator G) (X : C) :
  ∃ (P : C) (hP : Projective P) (hS : IsSeparator P) (f : P ⟶ X), Epi f := by
  sorry

/-- In an abelian category, injective objects are closed under products. -/
lemma injective_pi
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  {ι : Type*} (X : ι → C) (hX : ∀ i, Injective (X i)) :
  Injective (∏ X) := by
  sorry

/-- In an abelian category, projective objects are closed under coproducts. -/
lemma projective_sigma
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  {ι : Type*} (X : ι → C) (hX : ∀ i, Projective (X i)) :
  Projective (∐ X) := by
  sorry

/-- In an abelian category, the zero object is both injective and projective
iff the category is semisimple (one direction). -/
lemma zero_injective_of_semisimple
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, IsSplittingIdempotent (𝟙 X)) :
  Injective (0 : C) := by
  sorry

/-- In an abelian category, the zero object injective and projective implies
every epimorphism splits (one direction of semisimplicity). -/
lemma epi_splits_of_zero_injective_projective
  {C : Type*} [Category C] [Abelian C]
  [Injective (0 : C)] [Projective (0 : C)] :
  ∀ {X Y : C} (f : X ⟶ Y), Epi f → ∃ s, f ≫ s = 𝟙 Y := by
  sorry

/-- Injective objects are closed under isomorphism. -/
lemma Injective_of_iso
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} (e : X ≅ Y) [Injective X] :
  Injective Y := by
  sorry

/-- Projective objects are closed under isomorphism. -/
lemma Projective_of_iso
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} (e : X ≅ Y) [Projective X] :
  Projective Y := by
  sorry

/-- Injective objects form a replete subcategory. -/
lemma Injective.replete
  {C : Type*} [Category C] [Abelian C]
  (X : C) (Y : C) (e : X ≅ Y) [Injective X] :
  Injective Y := by
  sorry

/-- Projective objects form a replete subcategory. -/
lemma Projective.replete
  {C : Type*} [Category C] [Abelian C]
  (X : C) (Y : C) (e : X ≅ Y) [Projective X] :
  Projective Y := by
  sorry

/-- In an abelian category, subobjects of an injective object are injective if they split. -/
lemma Injective_of_split_mono
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Injective Y] (f : X ⟶ Y) [Mono f]
  (s : Y ⟶ X) (hs : f ≫ s = 𝟙 X) :
  Injective X := by
  sorry

/-- In an abelian category, quotient objects of a projective object are projective if they split. -/
lemma Projective_of_split_epi
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Projective X] (f : X ⟶ Y) [Epi f]
  (s : Y ⟶ X) (hs : s ≫ f = 𝟙 Y) :
  Projective Y := by
  sorry

/-- The opposite of an injective object is projective. -/
lemma Injective.op_projective
  {C : Type*} [Category C] [Abelian C]
  (X : C) [Injective X] :
  Projective (Opposite.op X) := by
  sorry

/-- The opposite of a projective object is injective. -/
lemma Projective.op_injective
  {C : Type*} [Category C] [Abelian C]
  (X : C) [Projective X] :
  Injective (Opposite.op X) := by
  sorry

/-- Under an anti-equivalence, injective objects correspond to projective objects. -/
lemma Injective_iff_projective_of_op_equiv
  {C : Type*} [Category C] [Abelian C] :
  (∀ X : C, Injective X ↔ Projective (Opposite.op X)) := by
  sorry

/-- In an abelian category, a generator detects epimorphisms. -/
lemma IsGenerator.detects_epi
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsGenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), Epi (u ≫ f)) :
  Epi f := by
  sorry

/-- In an abelian category, a cogenerator detects monomorphisms. -/
lemma IsCogenerator.detects_mono
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCogenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), Mono (f ≫ u)) :
  Mono f := by
  sorry

/-- A separator detects monomorphisms. -/
lemma IsSeparator.detects_mono
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), Mono (u ≫ f)) :
  Mono f := by
  sorry

/-- A coseparator detects epimorphisms. -/
lemma IsCoseparator.detects_epi
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), Epi (f ≫ u)) :
  Epi f := by
  sorry

/-- A separator detects isomorphisms. -/
lemma IsSeparator.detects_isIso
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : G ⟶ X), IsIso (u ≫ f)) :
  IsIso f := by
  sorry

/-- A coseparator detects isomorphisms. -/
lemma IsCoseparator.detects_isIso
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G)
  {X Y : C} (f : X ⟶ Y)
  (hf : ∀ (u : Y ⟶ G), IsIso (f ≫ u)) :
  IsIso f := by
  sorry

/-- In a preadditive category, a separator is a detector. -/
lemma IsSeparator.isDetector'
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsSeparator G) :
  IsDetector G := by
  sorry

/-- In a preadditive category, a coseparator is a codetector. -/
lemma IsCoseparator.isCodetector'
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsCoseparator G) :
  IsCodetector G := by
  sorry

/-- Well-poweredness transfers along an equivalence of categories. -/
lemma wellPowered_of_equivalence
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F] [WellPowered C] :
  WellPowered D := by
  sorry

/-- Co-well-poweredness transfers along an equivalence of categories. -/
lemma coWellPowered_of_equivalence
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F] [CoWellPowered C] :
  CoWellPowered D := by
  sorry

/-- Existence of an injective coseparator implies enough injectives. -/
lemma enoughInjectives_of_injective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsCoseparator G) :
  EnoughInjectives C := by
  sorry

/-- Existence of a projective separator implies enough projectives. -/
lemma enoughProjectives_of_projective_separator
  {C : Type*} [Category C] [Abelian C] [HasColimits C]
  (G : C) [Projective G] (hG : IsSeparator G) :
  EnoughProjectives C := by
  sorry

/-- A functor preserving injectives and having a right adjoint reflects enough injectives. -/
lemma EnoughInjectives.of_reflects
  {C D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
  (F : C ⥤ D) (G : D ⥤ C) (hAdj : F ⊣ G)
  (hF : ∀ X, Injective (F.obj X) → Injective X)
  [EnoughInjectives D] :
  EnoughInjectives C := by
  sorry

/-- A functor preserving projectives and having a left adjoint reflects enough projectives. -/
lemma EnoughProjectives.of_reflects
  {C D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
  (F : C ⥤ D) (G : D ⥤ C) (hAdj : G ⊣ F)
  (hF : ∀ X, Projective (F.obj X) → Projective X)
  [EnoughProjectives D] :
  EnoughProjectives C := by
  sorry

/-- In an abelian category with a generator, well-poweredness implies essentially small
subobject categories. -/
lemma essentiallySmall_subobject_of_wellPowered
  {C : Type*} [Category C] [Abelian C] [WellPowered C]
  (X : C) :
  EssentiallySmall (Subobject X) := by
  sorry

/-- In a Grothendieck abelian category, there exists an injective cogenerator. -/
lemma exists_injective_cogenerator_of_grothendieck
  {C : Type*} [Category C] [Abelian C]
  [HasColimits C] [AB5 C] [Grothendieck C] :
  ∃ (G : C), Injective G ∧ IsCogenerator G := by
  sorry

/-- In a Grothendieck abelian category, there exists an injective coseparator. -/
lemma exists_injective_coseparator_of_grothendieck
  {C : Type*} [Category C] [Abelian C]
  [HasLimits C] [HasColimits C] [AB5 C] [Grothendieck C] :
  ∃ (G : C), Injective G ∧ IsCoseparator G := by
  sorry

/-- Subobjects of `op X` are equivalent to quotient objects of `X` in an abelian category. -/
lemma subobject_op_equiv_quotient
  {C : Type*} [Category C] [Abelian C]
  (X : C) :
  Nonempty (Subobject (Opposite.op X) ≃ QuotObj X) := by
  sorry

/-- The forgetful functor from the category of injective objects is faithful. -/
lemma injective_forget_faithful
  {C : Type*} [Category C] [Abelian C] :
  Faithful (Injective.forget C) := by
  sorry

/-- The forgetful functor from the category of projective objects is faithful. -/
lemma projective_forget_faithful
  {C : Type*} [Category C] [Abelian C] :
  Faithful (Projective.forget C) := by
  sorry

/-- The kernel of a map between injective objects is injective (in a Grothendieck category). -/
lemma Injective.kernel
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {X Y : C} [Injective X] [Injective Y] (f : X ⟶ Y) :
  Injective (kernel f) := by
  sorry

/-- The cokernel of a map between projective objects is projective (in a dual Grothendieck). -/
lemma Projective.cokernel
  {C : Type*} [Category C] [Abelian C]
  [HasColimits C] [AB5op C]
  {X Y : C} [Projective X] [Projective Y] (f : X ⟶ Y) :
  Projective (cokernel f) := by
  sorry

/-- A product of coseparators is a coseparator in a preadditive category. -/
lemma isCoseparator_pi_preadditive
  {C : Type*} [Category C] [Preadditive C] [HasProducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsCoseparator (G i)) :
  IsCoseparator (∏ G) := by
  sorry

/-- A coproduct of separators is a separator in a preadditive category. -/
lemma isSeparator_sigma_preadditive
  {C : Type*} [Category C] [Preadditive C] [HasCoproducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsSeparator (G i)) :
  IsSeparator (∐ G) := by
  sorry

/-- If `G` is a separator then `op G` is a coseparator. -/
lemma isCoseparator_op_of_isSeparator
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G) :
  IsCoseparator (Opposite.op G) := by
  sorry

/-- If `G` is a coseparator then `op G` is a separator. -/
lemma isSeparator_op_of_isCoseparator
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G) :
  IsSeparator (Opposite.op G) := by
  sorry

/-- A projective separator in the opposite category corresponds to an injective coseparator. -/
lemma projective_separator_op_iff_injective_coseparator
  {C : Type*} [Category C] [Abelian C]
  (G : C) :
  (Projective (Opposite.op G) ∧ IsSeparator (Opposite.op G)) ↔
  (Injective G ∧ IsCoseparator G) := by
  sorry

/-- The category of subobjects of a separator is well-powered. -/
lemma WellPowered.subobject_of_separator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) :
  WellPowered (Subobject G) := by
  sorry

/-- If `G` is a generator and `C` has enough injectives, `G` embeds into an injective generator. -/
lemma exists_mono_to_injective_generator
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  {G : C} (hG : IsGenerator G) :
  ∃ (E : C), Injective E ∧ IsGenerator E ∧ ∃ f : G ⟶ E, Mono f := by
  sorry

/-- If `G` is a cogenerator and `C` has enough projectives, there is a projective cogenerator
mapping epimorphically to `G`. -/
lemma exists_epi_from_projective_cogenerator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  {G : C} (hG : IsCogenerator G) :
  ∃ (P : C), Projective P ∧ IsCogenerator P ∧ ∃ f : P ⟶ G, Epi f := by
  sorry

/-- In an abelian category, a generator which is injective is a cogenerator. -/
lemma IsGenerator.injective_isCogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsGenerator G) [Injective G] :
  IsCogenerator G := by
  sorry

/-- In an abelian category, a cogenerator which is projective is a generator. -/
lemma IsCogenerator.projective_isGenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCogenerator G) [Projective G] :
  IsGenerator G := by
  sorry

/-- A separator is a faithful object: `Hom(G, -)` is faithful. -/
lemma IsSeparator.faithful_hom
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G) :
  Faithful (CategoryTheory.yoneda.obj G) := by
  sorry

/-- A coseparator is a faithful object for the contravariant Yoneda embedding. -/
lemma IsCoseparator.faithful_coyoneda
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G) :
  Faithful (CategoryTheory.coyoneda.obj G) := by
  sorry

/-- A separator in a preadditive category is a nondegenerate object
with respect to the canonical bilinear pairing. -/
lemma IsSeparator.nondegenerate_bilinear
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsSeparator G) :
  ∀ {X : C} (f : X ⟶ G), (∀ g : G ⟶ X, g ≫ f = 0) → f = 0 := by
  sorry

/-- A coseparator in a preadditive category is nondegenerate in the second variable. -/
lemma IsCoseparator.nondegenerate_bilinear
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsCoseparator G) :
  ∀ {X : C} (f : G ⟶ X), (∀ g : X ⟶ G, f ≫ g = 0) → f = 0 := by
  sorry

/-- In an abelian category, every object admits an injective resolution of length 2
if there is an injective coseparator. -/
lemma exists_injective_resolution_length_two
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsCoseparator G) (X : C) :
  ∃ (I₀ I₁ : C) (f₀ : X ⟶ I₀) (f₁ : I₀ ⟶ I₁),
    Injective I₀ ∧ Injective I₁ ∧ Mono f₀ ∧ Exact f₀ f₁ := by
  sorry

/-- In an abelian category with an injective cogenerator, `Ext¹` detects monomorphisms. -/
lemma mono_of_Ext1_zero
  {C : Type*} [Category C] [Abelian C]
  (G : C) [Injective G] (hG : IsCogenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hExt : ∀ Z : C, Ext¹ C Y Z ⟶ Ext¹ C X Z = 0) :
  Mono f := by
  sorry

/-- In an abelian category with a projective generator, `Tor_1` detects epimorphisms. -/
lemma epi_of_Tor1_zero
  {C : Type*} [Category C] [Abelian C]
  (G : C) [Projective G] (hG : IsGenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hTor : ∀ Z : C, Tor₁ C Z X ⟶ Tor₁ C Z Y = 0) :
  Epi f := by
  sorry

/-- In an abelian category, any injective object is a direct summand of a product of copies
of an injective coseparator. -/
lemma injective_is_summand_of_coseparator_pi
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  (G : C) [Injective G] (hG : IsCoseparator G)
  (X : C) [Injective X] :
  ∃ (ι : Type*) (f : X ⟶ ∏ (fun _ : ι => G)) (g : ∏ (fun _ : ι => G) ⟶ X),
    f ≫ g = 𝟙 X := by
  sorry

/-- In an abelian category, any projective object is a direct summand of a coproduct
of copies of a projective separator. -/
lemma projective_is_summand_of_separator_sigma
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  (G : C) [Projective G] (hG : IsSeparator G)
  (X : C) [Projective X] :
  ∃ (ι : Type*) (f : ∐ (fun _ : ι => G) ⟶ X) (g : X ⟶ ∐ (fun _ : ι => G)),
    g ≫ f = 𝟙 X := by
  sorry

/-- In an abelian category, a separator is zero iff all hom-sets `Hom(G, X)` are zero. -/
lemma IsSeparator.eq_zero_iff
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) :
  (G = 0) ↔ (∀ X : C, (G ⟶ X) = {0}) := by
  sorry

/-- In an abelian category, a coseparator is zero iff all hom-sets `Hom(X, G)` are zero. -/
lemma IsCoseparator.eq_zero_iff
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCoseparator G) :
  (G = 0) ↔ (∀ X : C, (X ⟶ G) = {0}) := by
  sorry

/-- In an abelian category, a generator cannot be zero unless the category is trivial. -/
lemma generator_ne_zero_of_nontrivial
  {C : Type*} [Category C] [Abelian C] [Nontrivial C]
  {G : C} (hG : IsGenerator G) :
  G ≠ 0 := by
  sorry

/-- In an abelian category, a cogenerator cannot be zero unless the category is trivial. -/
lemma cogenerator_ne_zero_of_nontrivial
  {C : Type*} [Category C] [Abelian C] [Nontrivial C]
  {G : C} (hG : IsCogenerator G) :
  G ≠ 0 := by
  sorry

/-- In an abelian category, if every object is injective, the category is semisimple. -/
lemma semisimple_of_all_injective
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, Injective X) :
  Semisimple C := by
  sorry

/-- In an abelian category, if every object is projective, the category is semisimple. -/
lemma semisimple_of_all_projective
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, Projective X) :
  Semisimple C := by
  sorry

/-- The image of a monomorphism between injective objects is injective. -/
lemma Injective.image_of_mono
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Injective X] [Injective Y]
  (f : X ⟶ Y) [Mono f] :
  Injective (image f) := by
  sorry

/-- The coimage of an epimorphism between projective objects is projective. -/
lemma Projective.coimage_of_epi
  {C : Type*} [Category C] [Abelian C]
  {X Y : C} [Projective X] [Projective Y]
  (f : X ⟶ Y) [Epi f] :
  Projective (coimage f) := by
  sorry

/-- A separator which is injective and projective is both generator and cogenerator. -/
lemma IsSeparator.injective_projective_generator_cogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) [Injective G] [Projective G] :
  IsGenerator G ∧ IsCogenerator G := by
  sorry

/-- A coseparator which is injective and projective is both generator and cogenerator. -/
lemma IsCoseparator.injective_projective_generator_cogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsCoseparator G) [Injective G] [Projective G] :
  IsGenerator G ∧ IsCogenerator G := by
  sorry

/-- In an abelian category with enough injectives, every object admits an essential
monomorphism into an injective object. -/
lemma exists_essential_mono_to_injective
  {C : Type*} [Category C] [Abelian C] [HasLimits C] [EnoughInjectives C]
  (X : C) :
  ∃ (E : C) (hE : Injective E) (f : X ⟶ E), Mono f ∧ IsEssentialMono f := by
  sorry

/-- In an abelian category with enough projectives, every object admits an essential
epimorphism from a projective object. -/
lemma exists_essential_epi_from_projective
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  (X : C) :
  ∃ (P : C) (hP : Projective P) (f : P ⟶ X), Epi f ∧ IsEssentialEpi f := by
  sorry

/-- In an abelian category, if `G` is an injective generator then every object is a subobject
of a product of copies of `G`. -/
lemma exists_mono_to_pi_of_injective_generator
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  (G : C) [Injective G] (hG : IsGenerator G) (X : C) :
  ∃ (ι : Type*) (f : X ⟶ ∏ (fun _ : ι => G)), Mono f := by
  sorry

/-- In an abelian category, if `G` is a projective cogenerator then every object is a quotient
of a coproduct of copies of `G`. -/
lemma exists_epi_from_sigma_of_projective_cogenerator
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  (G : C) [Projective G] (hG : IsCogenerator G) (X : C) :
  ∃ (ι : Type*) (f : ∐ (fun _ : ι => G) ⟶ X), Epi f := by
  sorry

/-- In a preadditive category, the sum of two separators is a separator. -/
lemma isSeparator_binary_biprod
  {C : Type*} [Category C] [Preadditive C] [HasBinaryBiproducts C]
  {G H : C} (hG : IsSeparator G) (hH : IsSeparator H) :
  IsSeparator (G ⊞ H) := by
  sorry

/-- In a preadditive category, the sum of two coseparators is a coseparator. -/
lemma isCoseparator_binary_biprod
  {C : Type*} [Category C] [Preadditive C] [HasBinaryBiproducts C]
  {G H : C} (hG : IsCoseparator G) (hH : IsCoseparator H) :
  IsCoseparator (G ⊞ H) := by
  sorry

/-- In an abelian category, injective objects are closed under products indexed by a small type. -/
lemma injective_small_pi
  {C : Type*} [Category C] [Abelian C]
  {ι : Type v} [Small.{u} ι] (X : ι → C) (hX : ∀ i, Injective (X i))
  [HasProducts X] :
  Injective (∏ X) := by
  sorry

/-- In an abelian category, projective objects are closed under coproducts indexed by a small type. -/
lemma projective_small_sigma
  {C : Type*} [Category C] [Abelian C]
  {ι : Type v} [Small.{u} ι] (X : ι → C) (hX : ∀ i, Projective (X i))
  [HasCoproducts X] :
  Projective (∐ X) := by
  sorry

/-- An injective separator is an injective cogenerator. -/
lemma IsSeparator.injective_isInjectiveCogenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} [Injective G] (hG : IsSeparator G) :
  Injective G ∧ IsCogenerator G := by
  sorry

/-- A projective coseparator is a projective generator. -/
lemma IsCoseparator.projective_isProjectiveGenerator
  {C : Type*} [Category C] [Abelian C]
  {G : C} [Projective G] (hG : IsCoseparator G) :
  Projective G ∧ IsGenerator G := by
  sorry

/-- In an abelian category, if there exists an injective separator, then the category has enough
injectives. -/
lemma enoughInjectives_of_injective_separator
  {C : Type*} [Category C] [Abelian C] [HasLimits C]
  (G : C) [Injective G] (hG : IsSeparator G) :
  EnoughInjectives C := by
  sorry

/-- In an abelian category, if there exists a projective coseparator, then the category has enough
projectives. -/
lemma enoughProjectives_of_projective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasColimits C]
  (G : C) [Projective G] (hG : IsCoseparator G) :
  EnoughProjectives C := by
  sorry

/-- In a Grothendieck abelian category, any generator contains an injective generator
as an essential extension. -/
lemma exists_injective_generator_over_generator
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {G : C} (hG : IsGenerator G) :
  ∃ (E : C), Injective E ∧ IsGenerator E ∧ ∃ (f : G ⟶ E), IsEssentialMono f := by
  sorry

/-- In a Grothendieck abelian category, any cogenerator is a quotient of a projective cogenerator. -/
lemma exists_projective_cogenerator_onto_cogenerator
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {G : C} (hG : IsCogenerator G) :
  ∃ (P : C), Projective P ∧ IsCogenerator P ∧ ∃ (f : P ⟶ G), IsEssentialEpi f := by
  sorry