import Mathlib

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/

lemma MulAction.orbit_subset_iff [Monoid M] [MulAction M α] {a b : α} :
    MulAction.orbit M a ⊆ MulAction.orbit M b ↔
      ∃ g : M, g • a ∈ MulAction.orbit M b := by
  sorry

lemma MulAction.orbit_eq_iff [Monoid M] [MulAction M α] {a b : α} :
    MulAction.orbit M a = MulAction.orbit M b ↔
      (a ∈ MulAction.orbit M b ∧ b ∈ MulAction.orbit M a) := by
  sorry

lemma MulAction.mem_orbit_self_iff [Group G] [MulAction G α] {a b : α} :
    a ∈ MulAction.orbit G b ↔ ∃ g : G, g • b = a := by
  sorry

lemma MulAction.orbit_disjoint_iff [Group G] [MulAction G α] {a b : α} :
    Disjoint (MulAction.orbit G a) (MulAction.orbit G b) ↔
      ¬ MulAction.orbit G a = MulAction.orbit G b := by
  sorry

lemma MulAction.fixedPoints_subset_iff [Monoid M] [MulAction M α] (S : Set α) :
    MulAction.fixedPoints M α ⊆ S ↔
      ∀ a ∈ MulAction.fixedPoints M α, a ∈ S := by
  sorry

lemma MulAction.fixedPoints_eq_univ_iff [Group G] [MulAction G α] :
    MulAction.fixedPoints G α = Set.univ ↔
      ∀ g : G, ∀ a : α, g • a = a := by
  sorry

lemma MulAction.fixedPoints_nonempty_iff [Group G] [MulAction G α] :
    (MulAction.fixedPoints G α).Nonempty ↔
      ∃ a : α, ∀ g : G, g • a = a := by
  sorry

lemma MulAction.mem_fixedPoints_iff_smul_eq_self' [Monoid M] [MulAction M α] {a : α} :
    a ∈ MulAction.fixedPoints M α ↔
      ∀ g : M, g • a = a := by
  sorry

lemma MulAction.subsingleton_iff_orbit_subsingleton [Monoid M] [MulAction M α] :
    Subsingleton α ↔ ∀ a : α, (MulAction.orbit M a).Subsingleton := by
  sorry

lemma MulAction.orbit_eq_singleton_iff [Monoid M] [MulAction M α] {a : α} :
    MulAction.orbit M a = {a} ↔ a ∈ MulAction.fixedPoints M α := by
  sorry

lemma MulAction.mem_fixedPoints_of_orbit_eq_singleton [Monoid M] [MulAction M α] {a : α}
    (h : MulAction.orbit M a = {a}) :
    a ∈ MulAction.fixedPoints M α := by
  sorry

lemma MulAction.orbit_eq_singleton_of_mem_fixedPoints [Monoid M] [MulAction M α] {a : α}
    (h : a ∈ MulAction.fixedPoints M α) :
    MulAction.orbit M a = {a} := by
  sorry

lemma MulAction.stabilizer_eq_top_iff_subsingleton [Group G] [MulAction G α] :
    (∀ a : α, MulAction.stabilizer G a = ⊤) ↔ Subsingleton α := by
  sorry

lemma MulAction.stabilizer_nontrivial_iff [Group G] [MulAction G α] {a : α} :
    Nontrivial (MulAction.stabilizer G a) ↔
      ∃ g : G, g ≠ 1 ∧ g • a = a := by
  sorry

lemma MulAction.fixedPoints_subset_of_subsingleton [Monoid M] [MulAction M α] [Subsingleton α] :
    MulAction.fixedPoints M α ⊆ Set.univ := by
  sorry

lemma MulAction.fixedPoints_eq_univ_of_subsingleton [Monoid M] [MulAction M α] [Subsingleton α] :
    MulAction.fixedPoints M α = Set.univ := by
  sorry

/-! ### Cardinality / finiteness lemmas for orbits and fixed points -/

lemma MulAction.card_orbit_eq_card_orbit_of_mem
    [Group G] [MulAction G α] [Fintype G] [Fintype α]
    {a b : α} (h : b ∈ MulAction.orbit G a) :
    Fintype.card (MulAction.orbit G a) = Fintype.card (MulAction.orbit G b) := by
  sorry

lemma MulAction.finite_orbit_of_finite_type
    [Group G] [MulAction G α] [Finite G] (a : α) :
    (MulAction.orbit G a).Finite := by
  sorry

lemma MulAction.orbit_eq_univ_of_finite
    [Group G] [MulAction G α] [Finite α] (a : α) :
    MulAction.orbit G a = Set.univ ↔ IsPretransitive G α := by
  sorry

lemma MulAction.card_fixedPoints_le_card [Group G] [MulAction G α]
    [Fintype α] :
    Fintype.card (MulAction.fixedPoints G α) ≤ Fintype.card α := by
  sorry

lemma MulAction.card_orbit_mul_card_stabilizer
    [Group G] [MulAction G α] [Fintype G] {a : α}
    [Fintype (MulAction.orbit G a)] [Fintype (MulAction.stabilizer G a)] :
    Fintype.card (MulAction.orbit G a) *
      Fintype.card (MulAction.stabilizer G a) =
        Fintype.card G := by
  sorry

lemma MulAction.card_orbit_dvd_card_group
    [Group G] [MulAction G α] [Fintype G] {a : α}
    [Fintype (MulAction.orbit G a)] :
    Fintype.card (MulAction.orbit G a) ∣ Fintype.card G := by
  sorry

/-! ### Interaction with equivalences and embeddings -/

lemma MulAction.orbit_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g • a) = g • f a) (a : α) :
    MulAction.orbit G (f a) = f '' MulAction.orbit G a := by
  sorry

lemma MulAction.fixedPoints_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g • a) = g • f a) :
    MulAction.fixedPoints G β = f '' MulAction.fixedPoints G α := by
  sorry

lemma MulAction.stabilizer_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g • a) = g • f a) (a : α) :
    MulAction.stabilizer G (f a) = MulAction.stabilizer G a := by
  sorry

lemma MulAction.injective_orbit_map
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) (hinj : Function.Injective f) :
    Function.Injective fun a : α => MulAction.orbit G (f a) := by
  sorry

lemma MulAction.surjective_orbit_map
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) (hsurj : Function.Surjective f) :
    ∀ b : β, ∃ a : α, MulAction.orbit G b = MulAction.orbit G (f a) := by
  sorry

/-! ### Products, sums, and subtypes -/

lemma MulAction.orbit_prod_eq_prod
    [Monoid M] [MulAction M α] [MulAction M β] (a : α) (b : β) :
    MulAction.orbit M (a, b) ⊆
      (MulAction.orbit M a) ×ˢ (MulAction.orbit M b) := by
  sorry

lemma MulAction.orbit_prod_nonempty_iff
    [Monoid M] [MulAction M α] [MulAction M β] {x : α × β} :
    (MulAction.orbit M x).Nonempty ↔
      (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty := by
  sorry

lemma MulAction.fixedPoints_prod
    [Monoid M] [MulAction M α] [MulAction M β] :
    MulAction.fixedPoints M (α × β) =
      MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β := by
  sorry

lemma MulAction.stabilizer_prod
    [Group G] [MulAction G α] [MulAction G β] (x : α × β) :
    MulAction.stabilizer G x =
      MulAction.stabilizer G x.1 ⊓ MulAction.stabilizer G x.2 := by
  sorry

lemma MulAction.orbit_subtype_subset
    [Monoid M] [MulAction M α] (p : α → Prop) [DecidablePred p] (a : {x // p x}) :
    (Subtype.val '' MulAction.orbit M a) ⊆
      MulAction.orbit M (a : α) := by
  sorry

lemma MulAction.orbit_subtype_eq
    [Group G] [MulAction G α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g (x : α), p x → p (g • x)) (a : {x // p x}) :
    Subtype.val '' MulAction.orbit G a = MulAction.orbit G (a : α) := by
  sorry

lemma MulAction.stabilizer_subtype
    [Group G] [MulAction G α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g x, p x → p (g • x)) (a : {x // p x}) :
    MulAction.stabilizer G (a : α) ≤ MulAction.stabilizer G a := by
  sorry

lemma MulAction.fixedPoints_subtype
    [Monoid M] [MulAction M α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g x, p x → p (g • x)) :
    MulAction.fixedPoints M {x // p x} =
      {a | (a : α) ∈ MulAction.fixedPoints M α} := by
  sorry

lemma MulAction.orbit_sum_inl
    [Monoid M] [MulAction M α] [MulAction M β] (a : α) :
    MulAction.orbit M (Sum.inl a) =
      Sum.inl '' MulAction.orbit M a := by
  sorry

lemma MulAction.orbit_sum_inr
    [Monoid M] [MulAction M α] [MulAction M β] (b : β) :
    MulAction.orbit M (Sum.inr b) =
      Sum.inr '' MulAction.orbit M b := by
  sorry

lemma MulAction.fixedPoints_sum
    [Monoid M] [MulAction M α] [MulAction M β] :
    MulAction.fixedPoints M (Sum α β) =
      (Sum.inl '' MulAction.fixedPoints M α) ∪
      (Sum.inr '' MulAction.fixedPoints M β) := by
  sorry

/-! ### Quotients and orbit relations -/

lemma MulAction.quotient_orbitRel_pretransitive
    [Group G] [MulAction G α] :
    IsPretransitive G (MulAction.orbitRel.Quotient G α) := by
  sorry

lemma MulAction.orbit_preimage_quot_mk
    [Group G] [MulAction G α] (a : α) :
    MulAction.orbit G (Quot.mk _ a) =
      Set.univ := by
  sorry

lemma MulAction.orbitRel_class_of_orbit
    [Group G] [MulAction G α] (a : α) :
    {b | MulAction.orbitRel G α a b} =
      MulAction.orbit G a := by
  sorry

/-! ### Stabilizers and subgroups -/

lemma MulAction.stabilizer_mono
    [Group G] [MulAction G α] {a b : α}
    (h : MulAction.orbit G a ⊆ MulAction.orbit G b) :
    MulAction.stabilizer G b ≤ MulAction.stabilizer G a := by
  sorry

lemma MulAction.stabilizer_le_of_smul_eq
    [Group G] [MulAction G α] {a b : α} {g : G}
    (h : g • a = b) :
    g ⁻¹ • (MulAction.stabilizer G b) • g ≤
      MulAction.stabilizer G a := by
  sorry

lemma MulAction.stabilizer_subset_centralizer
    [Group G] [MulAction G G] [Mul G] (a : G) :
    MulAction.stabilizer G a ≤ Subgroup.centralizer G {a} := by
  sorry

lemma MulAction.stabilizer_subset_normalizer
    [Group G] [MulAction G (Set α)] (s : Set α) :
    MulAction.stabilizer G s ≤ Subgroup.normalizer {g : G | g • s = s} := by
  sorry

lemma MulAction.stabilizer_inter
    [Group G] [MulAction G α] (s t : Set α) :
    MulAction.stabilizer G (s ∩ t) ≥
      MulAction.stabilizer G s ⊓ MulAction.stabilizer G t := by
  sorry

lemma MulAction.stabilizer_union
    [Group G] [MulAction G α] (s t : Set α) :
    MulAction.stabilizer G (s ∪ t) ≤
      MulAction.stabilizer G s ⊓ MulAction.stabilizer G t := by
  sorry

lemma MulAction.stabilizer_sUnion
    [Group G] [MulAction G α] (𝒮 : Set (Set α)) :
    MulAction.stabilizer G (⋃₀ 𝒮) =
      ⨅ s ∈ 𝒮, MulAction.stabilizer G s := by
  sorry

/-! ### Fixed points and set operations -/

lemma MulAction.fixedPoints_mono
    [Monoid M] [MulAction M α] :
    Set.OrdConnected (MulAction.fixedPoints M α) := by
  sorry

lemma MulAction.fixedPoints_inter
    [Monoid M] [MulAction M α] (s t : Set α)
    (hs : s ⊆ MulAction.fixedPoints M α)
    (ht : t ⊆ MulAction.fixedPoints M α) :
    s ∩ t ⊆ MulAction.fixedPoints M α := by
  sorry

lemma MulAction.fixedPoints_sInter
    [Monoid M] [MulAction M α] (𝒮 : Set (Set α))
    (h : ∀ s ∈ 𝒮, s ⊆ MulAction.fixedPoints M α) :
    ⋂₀ 𝒮 ⊆ MulAction.fixedPoints M α := by
  sorry

lemma MulAction.mem_fixedPoints_smul_set
    [Monoid M] [MulAction M α] {s : Set α} :
    s ⊆ MulAction.fixedPoints M α ↔
      ∀ g : M, g • s = s := by
  sorry

/-! ### Equivariant maps and fixed points -/

lemma MulAction.map_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) :
    f '' MulAction.fixedPoints M α ⊆
      MulAction.fixedPoints M β := by
  sorry

lemma MulAction.preimage_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) :
    MulAction.fixedPoints M α ⊆
      {a | f a ∈ MulAction.fixedPoints M β} := by
  sorry

lemma MulAction.injective_map_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a)
    (hinj : Function.Injective f) :
    Function.Injective fun a : MulAction.fixedPoints M α =>
      (⟨f a.1, ?_⟩ : MulAction.fixedPoints M β) := by
  all_goals sorry

/-! ### Module / linear action lemmas -/

lemma Module.stabilizer_submodule_eq_bot_of_injective
    [Semiring R] [AddCommMonoid M] [Module R M]
    (S : Submodule R M)
    (hS : ∀ x ∈ S, (x : M) = 0 → x = 0) :
    MulAction.stabilizer Rˣ (S : Set M) = ⊥ := by
  sorry

lemma Module.fixedPoints_submodule_eq_top_of_surjective
    [Semiring R] [AddCommMonoid M] [Module R M]
    (S : Submodule R M)
    (hS : ∀ x : S, ∃ r : R, r • (x : M) = 0) :
    (MulAction.fixedPoints Rˣ (S : Set M)) = Set.univ := by
  sorry

lemma Module.smul_stabilizer_subset
    [Semiring R] [AddCommMonoid M] [Module R M]
    (x : M) :
    (Subsemiring.top R).toSubmonoid.map
      (MonoidHom.comp (IsScalarTower.toMonoidHom R R M)
        (MonoidHom.id _)) ≤
      MulAction.stabilizer Rˣ x := by
  sorry

lemma Module.stabilizer_span_singleton
    [Semiring R] [AddCommMonoid M] [Module R M] (x : M) :
    MulAction.stabilizer Rˣ (LinearSpan R ({x} : Set M)) =
      ⊥ := by
  sorry

lemma Module.fixedPoints_eq_bot_iff
    [Semiring R] [AddCommMonoid M] [Module R M] :
    (Submodule.restrictScalars R
      (Submodule.subtype (Submodule.bot : Submodule R M))).range =
        ⊥ ↔
      MulAction.fixedPoints R M = {0} := by
  sorry

/-! ### Additive action variants and interactions -/

lemma AddAction.orbit_subset_iff
    [AddMonoid G] [AddAction G α] {a b : α} :
    AddAction.orbit G a ⊆ AddAction.orbit G b ↔
      ∃ g : G, g +ᵥ a ∈ AddAction.orbit G b := by
  sorry

lemma AddAction.orbit_eq_iff
    [AddMonoid G] [AddAction G α] {a b : α} :
    AddAction.orbit G a = AddAction.orbit G b ↔
      (a ∈ AddAction.orbit G b ∧ b ∈ AddAction.orbit G a) := by
  sorry

lemma AddAction.fixedPoints_prod
    [AddMonoid G] [AddAction G α] [AddAction G β] :
    AddAction.fixedPoints G (α × β) =
      AddAction.fixedPoints G α ×ˢ AddAction.fixedPoints G β := by
  sorry

lemma AddAction.stabilizer_prod
    [AddGroup G] [AddAction G α] [AddAction G β] (x : α × β) :
    AddAction.stabilizer G x =
      AddAction.stabilizer G x.1 ⊓ AddAction.stabilizer G x.2 := by
  sorry

lemma AddAction.fixedPoints_sum
    [AddMonoid G] [AddAction G α] [AddAction G β] :
    AddAction.fixedPoints G (Sum α β) =
      (Sum.inl '' AddAction.fixedPoints G α) ∪
      (Sum.inr '' AddAction.fixedPoints G β) := by
  sorry

lemma AddAction.map_fixedPoints
    [AddMonoid G] [AddAction G α] [AddAction G β]
    (f : α → β) (hf : ∀ g a, f (g +ᵥ a) = g +ᵥ f a) :
    f '' AddAction.fixedPoints G α ⊆
      AddAction.fixedPoints G β := by
  sorry

lemma AddAction.orbit_congr
    [AddGroup G] [AddAction G α] [AddAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g +ᵥ a) = g +ᵥ f a) (a : α) :
    AddAction.orbit G (f a) = f '' AddAction.orbit G a := by
  sorry

/-! ### Pointwise set action lemmas -/

lemma smul_set_inter
    [Monoid M] [Mul α] [MulAction M α] (g : M) (s t : Set α) :
    g • (s ∩ t) = (g • s) ∩ (g • t) := by
  sorry

lemma smul_set_diff
    [Monoid M] [Mul α] [MulAction M α] (g : M) (s t : Set α) :
    g • (s \ t) = (g • s) \ (g • t) := by
  sorry

lemma smul_set_sInter
    [Monoid M] [Mul α] [MulAction M α] (g : M) (𝒮 : Set (Set α)) :
    g • ⋂₀ 𝒮 = ⋂₀ (g • 𝒮) := by
  sorry

lemma smul_set_sUnion
    [Monoid M] [Mul α] [MulAction M α] (g : M) (𝒮 : Set (Set α)) :
    g • ⋃₀ 𝒮 = ⋃₀ (g • 𝒮) := by
  sorry

/-! ### Nontriviality and subsingleton criteria -/

lemma MulAction.nonempty_fixedPoints_orbits_nontrivial
    [Group G] [MulAction G α]
    (h : ∀ a : α, (MulAction.orbit G a).Nonempty) :
    Nonempty (MulAction.fixedPoints G α) ∨ Nontrivial G := by
  sorry

lemma MulAction.subsingleton_of_all_fixedPoints
    [Group G] [MulAction G α]
    (h : ∀ g a, g • a = a) :
    Subsingleton α := by
  sorry

lemma MulAction.nontrivial_of_two_orbits
    [Group G] [MulAction G α] {a b : α}
    (h : a ∉ MulAction.orbit G b) :
    Nontrivial α := by
  sorry

/-! ### Miscellaneous -/

lemma smul_eq_smul_of_stabilizer_le
    [Group G] [Mul α] [MulAction G α]
    {g h : G} {a : α}
    (H : MulAction.stabilizer G a ≤ ⊥)
    (hg : g • a = a) (hh : h • a = a) :
    g = h := by
  sorry

lemma MulAction.orbit_image_eq
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a)
    (a : α) :
    f '' MulAction.orbit G a ⊆ MulAction.orbit G (f a) := by
  sorry

lemma MulAction.orbit_image_eq_of_surjective
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a)
    (hsurj : Function.Surjective f) (a : α) :
    f '' MulAction.orbit G a = MulAction.orbit G (f a) := by
  sorry