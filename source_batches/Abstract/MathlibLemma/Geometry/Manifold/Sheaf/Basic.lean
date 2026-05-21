import Mathlib

universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type v) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

-- 1
lemma localPredicate_pred_iff_liftProp
    (hG : LocalInvariantProp G G' P) {U : Opens (TopCat.of M)}
    (f : U → M') :
    (hG.localPredicate M M').pred f ↔ ChartedSpace.LiftProp P f := by
  sorry

-- 2
lemma localPredicate_pred_mk_subtype
    (hG : LocalInvariantProp G G' P) {U : Opens (TopCat.of M)}
    (f : U → M') :
    (hG.localPredicate M M').pred (fun x => f x) ↔ ChartedSpace.LiftProp P f := by
  sorry

-- 3
lemma localPredicate_res_iff
    (hG : LocalInvariantProp G G' P) {U V : Opens (TopCat.of M)}
    (i : U ⟶ V) (f : V → M') :
    (hG.localPredicate M M').pred (f ∘ Opens.inclusion (CategoryTheory.leOfHom i)) ↔
      ChartedSpace.LiftProp P (f ∘ Opens.inclusion (CategoryTheory.leOfHom i)) := by
  sorry

-- 4
lemma localPredicate_of_liftPropAt
    (hG : LocalInvariantProp G G' P) {U : Opens (TopCat.of M)}
    (f : U → M') (h : ∀ x, ChartedSpace.LiftPropAt P f x) :
    (hG.localPredicate M M').pred f := by
  sorry

-- 5
lemma localPredicate_pointwise_of_locality
    (hG : LocalInvariantProp G G' P) {U : Opens (TopCat.of M)}
    (f : U → M') :
    (hG.localPredicate M M').pred f ↔
      ∀ x : U, ∃ (V : Opens (TopCat.of M)) (hx : x.1 ∈ V),
        (x.1 ∈ V) ∧
        ChartedSpace.LiftProp P (f ∘ Opens.inclusion (show V ≤ U from ?_)) := by
  sorry

-- 6
lemma localPredicate_mono_map
    (hG : LocalInvariantProp G G' P) {U V : Opens (TopCat.of M)}
    (i : U ⟶ V) (f : V → M') :
    (hG.localPredicate M M').pred f →
    (hG.localPredicate M M').pred (f ∘ Opens.inclusion (CategoryTheory.leOfHom i)) := by
  sorry

-- 7
lemma localPredicate_of_isUnit_res
    (hG : LocalInvariantProp G G' P) {U V : Opens (TopCat.of M)}
    (i : U ⟶ V) [IsIso i] (f : U → M') :
    (hG.localPredicate M M').pred f →
    (hG.localPredicate M M').pred (fun x => f (inv (opensIsoOfIso (asIso i)) x)) := by
  sorry

-- 8
lemma sheaf_obj_eq_subtype
    (hG : LocalInvariantProp G G' P) (U : (Opens (TopCat.of M))ᵒᵖ) :
    ((hG.sheaf M M').val.obj U) =
      { f : (unop U) → M' // ChartedSpace.LiftProp P f } := by
  sorry

-- 9
lemma sheaf_section_ext
    (hG : LocalInvariantProp G G' P) (U : (Opens (TopCat.of M))ᵒᵖ)
    {f g : (hG.sheaf M M').val.obj U}
    (h : (f : (unop U) → M') = g) : f = g := by
  sorry

-- 10
lemma sheaf_section_eq_iff_funext
    (hG : LocalInvariantProp G G' P) (U : (Opens (TopCat.of M))ᵒᵖ)
    (f g : (hG.sheaf M M').val.obj U) :
    f = g ↔ (f : (unop U) → M') = g := by
  sorry

-- 11
lemma sheaf_section_comp_inclusion
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (i : U ⟶ V)
    (f : (hG.sheaf M M').val.obj (op V)) :
    ((hG.sheaf M M').val.map i.op f : _) =
      ⟨(f : V → M') ∘ Opens.inclusion (CategoryTheory.leOfHom i),
        by
          have := (StructureGroupoid.LocalInvariantProp.section_spec (M:=M) (M':=M') hG
            (op V) f)
          sorry⟩ := by
  sorry

-- 12
lemma sheaf_section_spec_iff
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    (StructureGroupoid.LocalInvariantProp.section_spec (M:=M) (M':=M') hG U f) =
      f.2 := by
  sorry

-- 13
lemma sheaf_forget_toType_injective_on_sections
    (hG : LocalInvariantProp G G' P) (U : (Opens (TopCat.of M))ᵒᵖ) :
    Function.Injective fun f : (hG.sheaf M M').val.obj U =>
      (f : (unop U) → M') := by
  sorry

-- 14
lemma sheaf_section_restrict
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : (hG.sheaf M M').val.obj (op V)) :
    ((hG.sheaf M M').val.map (homOfLE hUV).op f).1 =
      (f : V → M') ∘ Opens.inclusion hUV := by
  sorry

-- 15
lemma sheaf_section_res_spec
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : (hG.sheaf M M').val.obj (op V)) :
    ChartedSpace.LiftProp P
      ((hG.sheaf M M').val.map (homOfLE hUV).op f : _) := by
  sorry

-- 16
lemma localPredicate_res_le
    (hG : LocalInvariantProp G G' P) {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : V → M') :
    ChartedSpace.LiftProp P f →
    ChartedSpace.LiftProp P (f ∘ Opens.inclusion hUV) := by
  sorry

-- 17
lemma localPredicate_glue_of_compatible
    (hG : LocalInvariantProp G G' P)
    {ι : Type*} {U : ι → Opens (TopCat.of M)}
    (f : ∀ i, (U i → M'))
    (hf : ∀ i, ChartedSpace.LiftProp P (f i))
    (hcomp : ∀ i j x (hx : x ∈ U i ∩ U j),
      f i ⟨x, hx.1⟩ = f j ⟨x, hx.2⟩) :
    ∃ g : (⋃ i, U i : Set (TopCat.of M)) → M',
      ChartedSpace.LiftProp P g := by
  sorry

-- 18
lemma sheaf_isSheaf_value
    (hG : LocalInvariantProp G G' P) :
    Presheaf.IsSheaf (hG.sheaf M M').val := by
  sorry

-- 19
lemma sheaf_section_of_restrict_eq
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    {f g : (hG.sheaf M M').val.obj (op V)}
    (h : ((hG.sheaf M M').val.map (homOfLE hUV).op f :
          (hG.sheaf M M').val.obj (op U)) =
        (hG.sheaf M M').val.map (homOfLE hUV).op g) :
    (f : V → M') = g := by
  sorry

-- 20
lemma sheaf_section_unique_glue
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {ι : Type*} (V : ι → Opens (TopCat.of M))
    (hcov : U.1 ⊆ ⋃ i, (V i).1)
    (f : ∀ i, (hG.sheaf M M').val.obj (op (V i)))
    (hcomp : ∀ i j,
      ((hG.sheaf M M').val.map
        (homOfLE (by intro x hx; exact And.left hx)).op (f i) :
        _) =
      (hG.sheaf M M').val.map
        (homOfLE (by intro x hx; exact And.right hx)).op (f j)) :
    ∃! g : (hG.sheaf M M').val.obj (op U),
      ∀ i,
        (hG.sheaf M M').val.map (homOfLE ?_).op g = f i := by
  sorry

-- 21
lemma liftProp_of_comp_chart
    (hG : LocalInvariantProp G G' P)
    {U : Opens M} (f : U → M')
    (h : ∀ x, ∀ c : ChartedSpace.ChartAt H M x.1,
      ChartedSpace.LiftProp P ((fun y => f ⟨c.symm y, ?_⟩))) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 22
lemma section_spec_restrict
    (hG : LocalInvariantProp G G' P)
    {U V : (Opens (TopCat.of M))ᵒᵖ} (i : U ⟶ V)
    (f : (hG.sheaf M M').val.obj V) :
    ChartedSpace.LiftProp P
      ((hG.sheaf M M').val.map i f : _) := by
  sorry

-- 23
lemma localPredicate_comp_chartedSpace_mk
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') :
    (hG.localPredicate M M').pred f →
    ∀ x, ∀ c : ChartedSpace.ChartAt H M x.1,
      ChartedSpace.LiftPropAt P f x := by
  sorry

-- 24
lemma liftProp_congr
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {f g : U → M'}
    (hfg : ∀ x, f x = g x) :
    ChartedSpace.LiftProp P f ↔ ChartedSpace.LiftProp P g := by
  sorry

-- 25
lemma liftPropAt_congr
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {f g : U → M'}
    (hfg : ∀ x, f x = g x) (x : U) :
    ChartedSpace.LiftPropAt P f x ↔ ChartedSpace.LiftPropAt P g x := by
  sorry

-- 26
lemma sheaf_map_injective
    (hG : LocalInvariantProp G G' P)
    {U V : (Opens (TopCat.of M))ᵒᵖ} (i : U ⟶ V)
    (hi : Function.Injective (Opens.inclusion (CategoryTheory.leOfHom i.unop))) :
    Function.Injective fun f : (hG.sheaf M M').val.obj V =>
      (hG.sheaf M M').val.map i f := by
  sorry

-- 27
lemma sheaf_map_surjective_of_openEmbedding
    (hG : LocalInvariantProp G G' P)
    {U V : (Opens (TopCat.of M))ᵒᵖ} (i : U ⟶ V)
    (hi : OpenEmbedding (Opens.inclusion (CategoryTheory.leOfHom i.unop))) :
    Function.Surjective fun f : (hG.sheaf M M').val.obj U =>
      (hG.sheaf M M').val.map i f := by
  sorry

-- 28
lemma sheaf_section_ext_on_open
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    {V : Opens (TopCat.of M)} (hV : V ≤ unop U)
    {f g : (hG.sheaf M M').val.obj U}
    (h : ∀ x : V, (f : (unop U) → M') ⟨x, hV x.property⟩ =
                   (g : (unop U) → M') ⟨x, hV x.property⟩) :
    f = g := by
  sorry

-- 29
lemma section_spec_comp
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U)
    (φ : M' → M') :
    (ChartedSpace.LiftProp P (fun x => φ (f x))) → True := by
  sorry

-- 30
lemma liftProp_restrict
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {s : Set (TopCat.of M)} (hs : s ⊆ U)
    (f : U → M') (hf : ChartedSpace.LiftProp P f) :
    ChartedSpace.LiftProp P (fun x : (⟨s, ?_⟩ : Opens (TopCat.of M)) =>
      f ⟨x.1, hs x.2⟩) := by
  sorry

-- 31
lemma liftProp_of_eqOn
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {f g : U → M'}
    (hf : ChartedSpace.LiftProp P f)
    (hfg : Set.EqOn f g U) :
    ChartedSpace.LiftProp P g := by
  sorry

-- 32
lemma section_spec_eqOn
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f g : (hG.sheaf M M').val.obj U)
    (h : Set.EqOn (f : (unop U) → M') g (unop U)) :
    f = g := by
  sorry

-- 33
lemma localPredicate_iff_forall_liftPropAt
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') :
    (hG.localPredicate M M').pred f ↔
      ∀ x : U, ChartedSpace.LiftPropAt P f x := by
  sorry

-- 34
lemma liftPropAt_res
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : V → M') (x : U) :
    ChartedSpace.LiftPropAt P (f ∘ Opens.inclusion hUV) x ↔
      ChartedSpace.LiftPropAt P f ⟨x.1, hUV x.2⟩ := by
  sorry

-- 35
lemma liftProp_of_liftPropAt_subset
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M')
    (h : ∀ x, x.1 ∈ U → ChartedSpace.LiftPropAt P f ⟨x.1, ?_⟩) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 36
lemma liftProp_of_liftPropAt_dense
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M')
    (S : Set U) (hS : Dense S)
    (h : ∀ x ∈ S, ChartedSpace.LiftPropAt P f x) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 37
lemma sheaf_section_support_closed
    (hG : LocalInvariantProp G G' P)
    [T1Space M'] (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    IsClosed {x : unop U | f x = (Classical.choice ?_) } := by
  sorry

-- 38
lemma localPredicate_const
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (c : M') :
    (hG.localPredicate M M').pred (fun _ : U => c) ↔
      ChartedSpace.LiftProp P (fun _ : U => c) := by
  sorry

-- 39
lemma sheaf_section_const
    (hG : LocalInvariantProp G G' P)
    (c : M') :
    (ChartedSpace.LiftProp P fun _ : (⊤ : Opens (TopCat.of M)) => c) →
      ∃ s : (hG.sheaf M M').val.obj (op ⊤),
        (s : (⊤ : Opens (TopCat.of M)) → M') = fun _ => c := by
  sorry

-- 40
lemma sheaf_eval_at_point
    (hG : LocalInvariantProp G G' P)
    (x : M)
    (U : (Opens (TopCat.of M))ᵒᵖ) (hx : x ∈ unop U)
    (f : (hG.sheaf M M').val.obj U) :
    M' := by
  classical
  exact f ⟨x, hx⟩

-- 41
lemma sheaf_eval_at_point_continuous
    (hG : LocalInvariantProp G G' P)
    (x : M)
    (U : (Opens (TopCat.of M))ᵒᵖ) (hx : x ∈ unop U) :
    Continuous fun f : (hG.sheaf M M').val.obj U =>
      (f : (unop U) → M') ⟨x, hx⟩ := by
  sorry

-- 42
lemma sheaf_restrict_top
    (hG : LocalInvariantProp G G' P)
    (U : Opens (TopCat.of M)) :
    (hG.sheaf M M').val.obj (op U) ≃
      { f : (⊤ : Opens (TopCat.of M)) → M' //
          ChartedSpace.LiftProp P f ∧
          ∀ x : (⊤ : Opens (TopCat.of M)), x.1 ∈ U → True } := by
  sorry

-- 43
lemma liftProp_of_local_equiv
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (e : LocalEquiv U M')
    (h : ∀ x, ChartedSpace.LiftPropAt P e.toPartialEquiv.toEquiv.toFun x) :
    ChartedSpace.LiftProp P e.toPartialEquiv.toEquiv.toFun := by
  sorry

-- 44
lemma liftProp_comp
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {f g : U → M'}
    (hf : ChartedSpace.LiftProp P f)
    (hg : ChartedSpace.LiftProp P g) :
    ChartedSpace.LiftProp P (fun x => g x) := by
  sorry

-- 45
lemma sheaf_section_comp_eq
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (φ ψ : M' → M')
    (hφψ : φ = ψ) :
    (fun x => φ (f x)) = fun x => ψ (f x) := by
  sorry

-- 46
lemma localPredicate_compatible_with_comp
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (f : U → M') (φ : M' → M') :
    (hG.localPredicate M M').pred f →
    ChartedSpace.LiftProp P (fun x => φ (f x)) := by
  sorry

-- 47
lemma sheaf_section_restrict_eqOn
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : (hG.sheaf M M').val.obj (op V)) :
    Set.EqOn ((hG.sheaf M M').val.map (homOfLE hUV).op f :
      (hG.sheaf M M').val.obj (op U)) f U := by
  sorry

-- 48
lemma sheaf_isSubsheaf
    (hG : LocalInvariantProp G G' P) :
    TopCat.IsSubsheafToTypes (hG.localPredicate M M') := by
  sorry

-- 49
lemma sheaf_section_induction
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    {C : (hG.sheaf M M').val.obj U → Prop}
    (h0 : ∀ f, C f)
    (hres : ∀ {V : (Opens (TopCat.of M))ᵒᵖ} (i : V ⟶ U) (f : (hG.sheaf M M').val.obj U),
      C f → C ((hG.sheaf M M').val.map i f)) :
    ∀ f, C f := by
  sorry

-- 50
lemma sheaf_section_equalizer
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (φ ψ : M' → M') :
    { f : (hG.sheaf M M').val.obj U //
        ∀ x, φ (f x) = ψ (f x) } ≃
      { f : (unop U) → M' //
        ChartedSpace.LiftProp P f ∧ ∀ x, φ (f x) = ψ (f x) } := by
  sorry

-- 51
lemma localPredicate_image
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') :
    (hG.localPredicate M M').pred f →
      ∀ x, ∃ V : Opens (TopCat.of M), x.1 ∈ V ∧
        ChartedSpace.LiftProp P (f ∘ Opens.inclusion ?_) := by
  sorry

-- 52
lemma sheaf_section_comp_chart
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ) (f : (hG.sheaf M M').val.obj U)
    (x : unop U) :
    ∀ c : ChartedSpace.ChartAt H M x.1,
      ChartedSpace.LiftPropAt P (fun y => f y) x := by
  sorry

-- 53
lemma liftPropAt_of_nearLitter
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') (x : U)
    (V : Set U) (hV : x ∈ closure V)
    (h : ∀ y ∈ V, ChartedSpace.LiftPropAt P f y) :
    ChartedSpace.LiftPropAt P f x := by
  sorry

-- 54
lemma sheaf_pushforward
    (hG : LocalInvariantProp G G' P)
    (f : M ⟶ TopCat.of M)
    [IsIso f] :
    (hG.sheaf M M').val ⟶ (hG.sheaf M M').val := by
  sorry

-- 55
lemma liftProp_comp_inclusion
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M')
    {s : Set (TopCat.of M)} (hs : s ⊆ U)
    (hf : ChartedSpace.LiftProp P f) :
    ChartedSpace.LiftProp P (fun x : (⟨s, ?_⟩ : Opens (TopCat.of M)) =>
      f ⟨x.1, hs x.2⟩) := by
  sorry

-- 56
lemma sheaf_of_isEmpty
    (hG : LocalInvariantProp G G' P)
    [IsEmpty M] :
    Nonempty ((hG.sheaf M M').val.obj (op (⊤ : Opens (TopCat.of M)))) := by
  sorry

-- 57
lemma sheaf_section_on_empty_unique
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ) (hU : (unop U) = (⊥ : Opens (TopCat.of M))) :
    Subsingleton ((hG.sheaf M M').val.obj U) := by
  sorry

-- 58
lemma localPredicate_of_subsingleton
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} [Subsingleton U] (f : U → M') :
    (hG.localPredicate M M').pred f := by
  sorry

-- 59
lemma sheaf_section_constantOn_connected
    (hG : LocalInvariantProp G G' P)
    [PreconnectedSpace M'] {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (hconst : ∀ x y : unop U, f x = f y) :
    ∃ c : M', (f : unop U → M') = fun _ => c := by
  sorry

-- 60
lemma sheaf_section_compContinuous
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (φ : M' → M')
    (hφ : Continuous φ) :
    True := by
  trivial

-- 61
lemma sheaf_map_res_res
    (hG : LocalInvariantProp G G' P)
    {U V W : (Opens (TopCat.of M))ᵒᵖ}
    (iUV : U ⟶ V) (iVW : V ⟶ W)
    (f : (hG.sheaf M M').val.obj W) :
    (hG.sheaf M M').val.map iUV ((hG.sheaf M M').val.map iVW f) =
      (hG.sheaf M M').val.map (iUV ≫ iVW) f := by
  sorry

-- 62
lemma sheaf_map_id
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    (hG.sheaf M M').val.map (𝟙 U) f = f := by
  sorry

-- 63
lemma sheaf_section_spec_top
    (hG : LocalInvariantProp G G' P)
    (f : (hG.sheaf M M').val.obj (op (⊤ : Opens (TopCat.of M)))) :
    ChartedSpace.LiftProp P (f : (⊤ : Opens (TopCat.of M)) → M') := by
  simpa using
    (StructureGroupoid.LocalInvariantProp.section_spec (M:=M) (M':=M') hG
      (op (⊤ : Opens (TopCat.of M))) f)

-- 64
lemma liftProp_iff_forall_liftPropAt
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') :
    ChartedSpace.LiftProp P f ↔ ∀ x, ChartedSpace.LiftPropAt P f x := by
  sorry

-- 65
lemma liftPropAt_of_mem_nhds
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M') (x : U)
    (V : Set U) (hV : V ∈ 𝓝 x)
    (h : ∀ y ∈ V, ChartedSpace.LiftPropAt P f y) :
    ChartedSpace.LiftPropAt P f x := by
  sorry

-- 66
lemma liftProp_of_forall_liftPropAt_nhds
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M')
    (h : ∀ x, ∀ᶠ y in 𝓝 x, ChartedSpace.LiftPropAt P f y) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 67
lemma sheaf_section_comp_apply
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U)
    (x : unop U) :
    (f : unop U → M') x = f x := by
  rfl

-- 68
lemma sheaf_section_apply_mk
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (unop U) → M') (hf : ChartedSpace.LiftProp P f) (x : unop U) :
    (⟨f, hf⟩ : (hG.sheaf M M').val.obj U) x = f x := by
  rfl

-- 69
lemma localPredicate_res_antisymm
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V) (hVU : V ≤ U)
    (f : V → M') :
    (hG.localPredicate M M').pred (f ∘ Opens.inclusion hUV) ↔
      (hG.localPredicate M M').pred f := by
  sorry

-- 70
lemma sheaf_section_res_inclusion
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : (hG.sheaf M M').val.obj (op V)) (x : U) :
    ((hG.sheaf M M').val.map (homOfLE hUV).op f : _) x =
      f ⟨x.1, hUV x.2⟩ := by
  rfl

-- 71
lemma localPredicate_comp_left
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {V : Opens (TopCat.of M)}
    (hUV : U ≤ V) (f : V → M') :
    (hG.localPredicate M M').pred f →
    (hG.localPredicate M M').pred (f ∘ Opens.inclusion hUV) := by
  sorry

-- 72
lemma sheaf_restrict_eq_of_eqOn
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f g : (hG.sheaf M M').val.obj (op V))
    (h : ∀ x : U, f ⟨x.1, hUV x.2⟩ = g ⟨x.1, hUV x.2⟩) :
    (hG.sheaf M M').val.map (homOfLE hUV).op f =
      (hG.sheaf M M').val.map (homOfLE hUV).op g := by
  sorry

-- 73
lemma localPredicate_iff_liftProp_restrict_top
    (hG : LocalInvariantProp G G' P)
    (f : (⊤ : Opens (TopCat.of M)) → M') :
    (hG.localPredicate M M').pred f ↔ ChartedSpace.LiftProp P f := by
  sorry

-- 74
lemma sheaf_section_mem_subtype
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    f ∈ {g : (unop U) → M' | ChartedSpace.LiftProp P g} := by
  simpa using (StructureGroupoid.LocalInvariantProp.section_spec (M:=M) (M':=M') hG U f)

-- 75
lemma sheaf_section_range_subset
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    range (f : (unop U) → M') ⊆ univ := by
  intro x hx; trivial

-- 76
lemma localPredicate_closedUnder_pointwise
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (F : Set (U → M'))
    (hF : ∀ f ∈ F, ChartedSpace.LiftProp P f) :
    ∀ f ∈ F, (hG.localPredicate M M').pred f := by
  sorry

-- 77
lemma sheaf_mk_section
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (unop U) → M')
    (hf : ChartedSpace.LiftProp P f) :
    (hG.sheaf M M').val.obj U := ⟨f, hf⟩

-- 78
lemma liftProp_comp_inclusion_iff
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : V → M') :
    ChartedSpace.LiftProp P (f ∘ Opens.inclusion hUV) ↔
    ∀ x : U, ChartedSpace.LiftPropAt P (f ∘ Opens.inclusion hUV) x := by
  sorry

-- 79
lemma sheaf_section_res_apply
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    (f : (hG.sheaf M M').val.obj (op V)) (x : U) :
    ((hG.sheaf M M').val.map (homOfLE hUV).op f : _) x =
      f ⟨x.1, hUV x.2⟩ := by
  rfl

-- 80
lemma sheaf_section_eq_of_eqOn_univ
    (hG : LocalInvariantProp G G' P)
    (f g : (hG.sheaf M M').val.obj (op (⊤ : Opens (TopCat.of M))))
    (h : (f : _ → M') = g) :
    f = g := by
  ext x; simpa using congrArg (fun h => h x) h

-- 81
lemma sheaf_section_eq_of_eqOn_open
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    {V : Set (unop U)} (hV : IsOpen V) (hnonempty : V.Nonempty)
    (f g : (hG.sheaf M M').val.obj U)
    (h : ∀ x ∈ V, f x = g x) :
    f = g := by
  sorry

-- 82
lemma localPredicate_comp_equiv
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (e : U ≃ U) (f : U → M') :
    (hG.localPredicate M M').pred (fun x => f (e x)) ↔
    (hG.localPredicate M M').pred f := by
  sorry

-- 83
lemma liftProp_comp_equiv
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (e : U ≃ U) (f : U → M') :
    ChartedSpace.LiftProp P (fun x => f (e x)) ↔
      ChartedSpace.LiftProp P f := by
  sorry

-- 84
lemma liftProp_of_comp_equiv
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (e : U ≃ U)
    (f : U → M')
    (hf : ChartedSpace.LiftProp P (fun x => f (e x))) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 85
lemma sheaf_section_comp_equiv
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ} (e : unop U ≃ unop U)
    (f : (hG.sheaf M M').val.obj U) :
    (hG.sheaf M M').val.obj U := by
  refine ⟨fun x => f (e.symm x), ?_⟩; sorry

-- 86
lemma sheaf_section_comp_equiv_apply
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ} (e : unop U ≃ unop U)
    (f : (hG.sheaf M M').val.obj U) (x : unop U) :
    ((⟨fun x => f (e.symm x), ?_⟩ :
      (hG.sheaf M M').val.obj U) x) = f (e.symm x) := by
  sorry

-- 87
lemma sheaf_section_restrict_eq_self
    (hG : LocalInvariantProp G G' P)
    (U : Opens (TopCat.of M)) :
    (hG.sheaf M M').val.map (𝟙 (op U)) = 𝟙 _ := by
  ext X f x; rfl

-- 88
lemma sheaf_section_comp_res
    (hG : LocalInvariantProp G G' P)
    {U V W : Opens (TopCat.of M)} (hUV : U ≤ V) (hVW : V ≤ W)
    (f : (hG.sheaf M M').val.obj (op W)) (x : U) :
    ((hG.sheaf M M').val.map (homOfLE hUV).op
      ((hG.sheaf M M').val.map (homOfLE hVW).op f) : _) x =
    f ⟨x.1, (hVW (hUV x.2))⟩ := by
  rfl

-- 89
lemma sheaf_section_res_antisymm
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V) (hVU : V ≤ U)
    (f : (hG.sheaf M M').val.obj (op V)) :
    (hG.sheaf M M').val.map (homOfLE hUV).op f =
      (hG.sheaf M M').val.map (homOfLE hVU).op
        ((hG.sheaf M M').val.map (homOfLE hUV).op f) := by
  sorry

-- 90
lemma sheaf_section_eq_of_eqOn_dense
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (S : Set (unop U)) (hS : Dense S)
    (f g : (hG.sheaf M M').val.obj U)
    (h : ∀ x ∈ S, f x = g x) :
    f = g := by
  sorry

-- 91
lemma liftProp_of_local_const
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (f : U → M')
    (h : ∀ x, ∃ V : Opens (TopCat.of M), x.1 ∈ V ∧
        ∃ c : M', ∀ y : V, f ⟨y, ?_⟩ = c) :
    ChartedSpace.LiftProp P f := by
  sorry

-- 92
lemma sheaf_section_local_const
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (h : ∀ x : unop U, ∃ V : Opens (TopCat.of M),
          x.1 ∈ V ∧ V ≤ unop U ∧ ∃ c : M', ∀ y : V, f ⟨y, ?_⟩ = c) :
    True := by
  trivial

-- 93
lemma sheaf_section_comp_morphism
    (hG : LocalInvariantProp G G' P)
    (hG' : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    (hG'.sheaf M M').val.obj U := by
  refine ⟨(f : (unop U) → M'), ?_⟩; sorry

-- 94
lemma sheaf_eq_of_localPredicate_eq
    (hG hG' : LocalInvariantProp G G' P)
    (h : hG.localPredicate M M' = hG'.localPredicate M M') :
    hG.sheaf M M' = hG'.sheaf M M' := by
  sorry

-- 95
lemma sheaf_section_image_eq
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U) :
    range (f : (unop U) → M') =
      {y | ∃ x : unop U, f x = y} := by
  ext y; constructor <;> intro hy
  · simpa [range] using hy
  · rcases hy with ⟨x, rfl⟩; exact ⟨x, rfl⟩

-- 96
lemma sheaf_section_preimage_const
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U) (c : M') :
    {x : unop U | f x = c} =
      (fun x : unop U => f x) ⁻¹' {c} := by
  ext x; rfl

-- 97
lemma sheaf_section_subsingleton_of_subsingleton_codomain
    (hG : LocalInvariantProp G G' P)
    [Subsingleton M']
    (U : (Opens (TopCat.of M))ᵒᵖ) :
    Subsingleton ((hG.sheaf M M').val.obj U) := by
  sorry

-- 98
lemma sheaf_section_inhabited_of_inhabited_codomain
    (hG : LocalInvariantProp G G' P)
    [Inhabited M']
    (U : (Opens (TopCat.of M))ᵒᵖ) :
    Inhabited ((hG.sheaf M M').val.obj U) := by
  classical
  refine ⟨⟨fun _ => default, ?_⟩⟩
  sorry

-- 99
lemma localPredicate_comp_right
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (f : U → M') (φ : M' → M') :
    (hG.localPredicate M M').pred (fun x => φ (f x)) ↔
      ChartedSpace.LiftProp P (fun x => φ (f x)) := by
  rfl

-- 100
lemma sheaf_section_eq_iff
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f g : (hG.sheaf M M').val.obj U) :
    f = g ↔ ∀ x, f x = g x := by
  constructor
  · intro h; intro x; simpa [h]
  · intro h; ext x; exact h x