import Mathlib

variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isBounded_subset_Union {s : ι → Set α} [Bornology α]
    (hs : IsBounded (⋃ i, s i)) {t : Set ι} (ht : (⋃ i ∈ t, s i) = ⋃ i, s i) :
    (∀ i ∈ t, IsBounded (s i)) := by
  sorry

lemma Bornology.isBounded_Union_of_mono_subtype [Bornology α] {s : ι → Set α} {t : Set ι}
    (hmono : ∀ ⦃i j⦄, i ∈ t → j ∈ t → i ≠ j → Disjoint (s i) (s j))
    (hfin : (⋃ i ∈ t, s i).Finite) :
    IsBounded (⋃ i ∈ t, s i) := by
  sorry

lemma Bornology.isBounded_image_preimage_inter [Bornology α] [Bornology β]
    {f : α → β} (hf : (cobounded β).comap f ≤ cobounded α)
    {s : Set β} (hs : IsBounded s) :
    IsBounded (f ⁻¹' s) := by
  sorry

lemma Bornology.isBounded_image_iff [Bornology α] [Bornology β] {f : α → β}
    (h : (cobounded β).comap f ≤ cobounded α) {s : Set α} :
    IsBounded (f '' s) ↔ ∃ t ⊆ s, IsBounded t ∧ f '' s ⊆ f '' t := by
  sorry

lemma Bornology.isBounded_image_subtype_val [Bornology α] {s : Set α}
    (hs : IsBounded s) :
    IsBounded (Subtype.val '' (univ : Set {x // x ∈ s})) := by
  sorry

lemma Bornology.isBounded_of_image_subtype_val [Bornology α] {s : Set α}
    (hs : IsBounded (Subtype.val '' (univ : Set {x // x ∈ s}))) :
    IsBounded s := by
  sorry

lemma Bornology.isBounded_subtype_iff [Bornology α] {s : Set α} :
    @Bornology.IsBounded {x // x ∈ s} _ (univ : Set {x // x ∈ s}) ↔ IsBounded s := by
  sorry

lemma Bornology.isBounded_preimage_subtype_val [Bornology α] {s t : Set α}
    (ht : IsBounded t) :
    IsBounded ((Subtype.val) ⁻¹' t) := by
  sorry

lemma Bornology.isBounded_image_inl [Bornology α β]
    [Bornology (Sum α β)] {s : Set α} (hs : IsBounded s) :
    IsBounded (Sum.inl '' s : Set (Sum α β)) := by
  sorry

lemma Bornology.isBounded_image_inr [Bornology α β]
    [Bornology (Sum α β)] {s : Set β} (hs : IsBounded s) :
    IsBounded (Sum.inr '' s : Set (Sum α β)) := by
  sorry

lemma Bornology.isBounded_sum_iff [Bornology α] [Bornology β] [Bornology (Sum α β)]
    {s : Set (Sum α β)} :
    IsBounded s ↔
      IsBounded (Sum.inl ⁻¹' s : Set α) ∧ IsBounded (Sum.inr ⁻¹' s : Set β) := by
  sorry

lemma Bornology.isBounded_preimage_inl [Bornology α β]
    [Bornology (Sum α β)] {s : Set (Sum α β)}
    (hs : IsBounded s) :
    IsBounded (Sum.inl ⁻¹' s : Set α) := by
  sorry

lemma Bornology.isBounded_preimage_inr [Bornology α β]
    [Bornology (Sum α β)] {s : Set (Sum α β)}
    (hs : IsBounded s) :
    IsBounded (Sum.inr ⁻¹' s : Set β) := by
  sorry

lemma Bornology.isBounded_prod_mk [Bornology α] [Bornology β] {s : Set α} {t : Set β}
    (hs : IsBounded s) (ht : IsBounded t) :
    @Bornology.IsBounded (α × β) _ (s ×ˢ t) := by
  sorry

lemma Bornology.isBounded_fst_image [Bornology α] [Bornology β]
    {s : Set (α × β)} (hs : IsBounded s) :
    IsBounded ((Prod.fst) '' s : Set α) := by
  sorry

lemma Bornology.isBounded_snd_image [Bornology α] [Bornology β]
    {s : Set (α × β)} (hs : IsBounded s) :
    IsBounded ((Prod.snd) '' s : Set β) := by
  sorry

lemma Bornology.isBounded_prod_of_fst_snd [Bornology α] [Bornology β]
    {s : Set (α × β)}
    (h₁ : IsBounded ((Prod.fst) '' s : Set α))
    (h₂ : IsBounded ((Prod.snd) '' s : Set β)) :
    IsBounded s := by
  sorry

lemma Bornology.isBounded_preimage_fst [Bornology α] [Bornology β]
    {t : Set α} (ht : IsBounded t) :
    IsBounded ((Prod.fst) ⁻¹' t : Set (α × β)) := by
  sorry

lemma Bornology.isBounded_preimage_snd [Bornology α] [Bornology β]
    {t : Set β} (ht : IsBounded t) :
    IsBounded ((Prod.snd) ⁻¹' t : Set (α × β)) := by
  sorry

lemma Bornology.isBounded_pi_iff [∀ i, Bornology (α i)] {s : Set (∀ i, α i)} :
    IsBounded s ↔ ∀ i, IsBounded ((fun f => f i) '' s : Set (α i)) := by
  sorry

lemma Bornology.isBounded_range [Bornology α] {f : β → α}
    (hf : Tendsto f Filter.cofinite (cobounded α)) :
    IsBounded (Set.range f) := by
  sorry

lemma Bornology.isBounded_subsingleton [Bornology α] {s : Set α}
    (hs : s.Subsingleton) (hne : s.Nonempty) :
    IsBounded s := by
  sorry

lemma Bornology.isBounded_diff_of_isCobounded [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsCobounded t) :
    IsBounded (s \ t) := by
  sorry

lemma Bornology.isBounded_diff_iff [Bornology α] {s t : Set α} :
    IsBounded (s \ t) ↔ IsBounded s ∧ IsCobounded t := by
  sorry

lemma Bornology.isBounded_inter_isCobounded [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsCobounded t) :
    IsBounded (s ∩ t) := by
  sorry

lemma Bornology.isCobounded_union_isBounded [Bornology α]
    {s t : Set α} (hs : IsCobounded s) (ht : IsBounded t) :
    IsCobounded (s ∪ t) := by
  sorry

lemma Bornology.isBounded_image_injective [Bornology α] [Bornology β]
    {f : α → β} (hf : Function.Injective f)
    (hcomap : (cobounded β).comap f ≤ cobounded α) {s : Set α} :
    IsBounded (f '' s) ↔ IsBounded s := by
  sorry

lemma Bornology.isCobounded_preimage_injective [Bornology α] [Bornology β]
    {f : α → β} (hf : Function.Injective f)
    (hmap : cobounded α ≤ (cobounded β).comap f) {s : Set β} :
    IsCobounded (f ⁻¹' s) ↔ IsCobounded s := by
  sorry

lemma Bornology.isBounded_unionᵢ_monotone [Bornology α] {s : ι → Set α}
    (hmono : Monotone s) (hnonempty : ∃ i, IsBounded (s i)) :
    IsBounded (⋃ i, s i) := by
  sorry

lemma Bornology.isBounded_iUnion_of_finite_range [Bornology α]
    {s : ι → Set α} (hfin : (Set.range s).Finite)
    (h : ∀ i, IsBounded (s i)) :
    IsBounded (⋃ i, s i) := by
  sorry

lemma Bornology.isBounded_iInter_subset_univ [Bornology α]
    {s : ι → Set α} (h : ∀ i, IsBounded (s i)) :
    IsBounded (⋂ i, s i) := by
  sorry

lemma Bornology.isBounded_of_subset_univ [Bornology α]
    [BoundedSpace α] {s : Set α} (hsub : s ⊆ (univ : Set α)) :
    IsBounded s := by
  sorry

lemma Bornology.isBounded_preimage_injective_iff [Bornology α] [Bornology β]
    {f : α → β} (hf : Function.Injective f)
    (hmap : cobounded α ≤ (cobounded β).comap f)
    (hcomap : (cobounded β).comap f ≤ cobounded α)
    {s : Set β} :
    IsBounded (f ⁻¹' s) ↔ IsBounded s := by
  sorry

lemma Bornology.isCobounded_Union_iff [Bornology α] {s : ι → Set α} :
    IsCobounded (⋃ i, s i) ↔ ∀ᶠ i in Filter.cofinite, IsCobounded (s i) := by
  sorry

lemma Bornology.isBounded_Inter_iff [Bornology α] {s : ι → Set α} :
    IsBounded (⋂ i, s i) ↔ ∀ᶠ i in Filter.cofinite, IsBounded (s i) := by
  sorry

lemma Bornology.isBounded_preimage_iff [Bornology β] [Bornology α]
    {f : α → β} (h : cobounded α = (cobounded β).comap f) {s : Set β} :
    IsBounded (f ⁻¹' s) ↔ IsBounded s := by
  sorry

lemma Bornology.isCobounded_image_iff [Bornology β] [Bornology α]
    {f : α → β} (h : cobounded β = (cobounded α).map f) {s : Set α} :
    IsCobounded (f '' s) ↔ IsCobounded s := by
  sorry

lemma Bornology.isBounded_preimage_embedding [Bornology α] [Bornology β]
    {f : α ↪ β} (hf : cobounded α = (cobounded β).comap f) {s : Set β} :
    IsBounded (f ⁻¹' s) ↔ IsBounded s := by
  sorry

lemma Bornology.isCobounded_image_embedding [Bornology α] [Bornology β]
    {f : α ↪ β} (hf : cobounded β = (cobounded α).map f) {s : Set α} :
    IsCobounded (f '' s) ↔ IsCobounded s := by
  sorry

lemma Bornology.isBounded_compact_subset [TopologicalSpace α] [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsClosed t) (hsub : t ⊆ s) :
    IsBounded t := by
  sorry

lemma Bornology.isBounded_closure [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsBounded s) :
    IsBounded (closure s) := by
  sorry

lemma Bornology.isBounded_interior [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsBounded s) :
    IsBounded (interior s) := by
  sorry

lemma Bornology.isBounded_frontier [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsBounded s) :
    IsBounded (frontier s) := by
  sorry

lemma Bornology.isBounded_of_compact [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsCompact s) :
    IsBounded s := by
  sorry

lemma Bornology.compactSpace_of_boundedSpace [TopologicalSpace α] [Bornology α]
    [BoundedSpace α] [T1Space α] :
    CompactSpace α := by
  sorry

lemma Bornology.tendsto_cobounded_of_isBounded_image [Bornology α] [Bornology β]
    {f : α → β} {l : Filter α}
    (h : ∀ᶠ s in l.smallSets, ∀ t ⊆ s, IsBounded (f '' t)) :
    Tendsto f l (cobounded β) := by
  sorry

lemma Bornology.IsBounded.ssubset_univ [Bornology α]
    {s : Set α} (hs : IsBounded s) (hss : s ⊂ (univ : Set α)) :
    True := by
  sorry

lemma Bornology.isBounded_Union_heterogeneous [Bornology α]
    {s : ι → Set α} (hfinite : (⋃ i, s i).Finite) :
    IsBounded (⋃ i, s i) := by
  sorry

lemma Bornology.isBounded_Inter_heterogeneous [Bornology α]
    {s : ι → Set α} (hnonempty : (⋂ i, s i).Nonempty) :
    IsBounded (⋂ i, s i) → ∀ i, IsBounded (s i) := by
  sorry

lemma Bornology.isBounded_sInter_Union [Bornology α]
    {S : Set (Set α)} (hS : S.Finite) :
    IsBounded (⋃ s ∈ S, s) := by
  sorry

lemma Bornology.isCobounded_sUnion_Union [Bornology α]
    {S : Set (Set α)} (hS : S.Finite) :
    IsCobounded (⋂ s ∈ S, s) := by
  sorry

lemma Bornology.tendsto_atTop_of_isBounded_range [Semiring α]
    [TopologicalSpace α] [Bornology α]
    {f : ℕ → α} (h : IsBounded (Set.range f)) :
    Tendsto f atTop (cobounded α) := by
  sorry

lemma Bornology.isBounded_image_multiset_attach [Bornology α]
    (s : Multiset α) :
    IsBounded (↑s.toFinset : Set α) := by
  sorry

lemma Bornology.isBounded_finset [Bornology α] (s : Finset α) :
    IsBounded (↑s : Set α) := by
  sorry

lemma Bornology.isBounded_range_finite [Bornology α]
    {f : β → α} (hfin : (Set.range f).Finite) :
    IsBounded (Set.range f) := by
  sorry

lemma Bornology.isBounded_image_finite [Bornology α]
    {f : β → α} {s : Set β} (hfin : (f '' s).Finite) :
    IsBounded (f '' s) := by
  sorry

lemma Bornology.isBounded_of_finite_subtype [Bornology α]
    {p : α → Prop} [Fintype {x // p x}] :
    IsBounded {x | p x} := by
  sorry

lemma Bornology.isBounded_univ_subtype [Bornology α] (p : α → Prop) :
    @IsBounded {x // p x} _ (univ : Set {x // p x}) ↔ IsBounded {x | p x} := by
  sorry

lemma Bornology.isBounded_preimage_coe_subtype [Bornology α]
    {p : α → Prop} {s : Set α} (hs : IsBounded s) :
    IsBounded ((Subtype.val : {x // p x} → α) ⁻¹' s) := by
  sorry

lemma Bornology.isCobounded_preimage_coe_subtype [Bornology α]
    {p : α → Prop} {s : Set α} (hs : IsCobounded s) :
    IsCobounded ((Subtype.val : {x // p x} → α) ⁻¹' s) := by
  sorry

lemma Bornology.isBounded_image_coe_subtype [Bornology α]
    {p : α → Prop} {s : Set {x // p x}} (hs : IsBounded s) :
    IsBounded ((Subtype.val) '' s : Set α) := by
  sorry

lemma Bornology.isCobounded_image_coe_subtype [Bornology α]
    {p : α → Prop} {s : Set {x // p x}} (hs : IsCobounded s) :
    IsCobounded ((Subtype.val) '' s : Set α) := by
  sorry

lemma Bornology.isBounded_range_of_injective [Bornology α]
    {f : β → α} (hf : Function.Injective f)
    (hs : IsBounded (Set.range f)) :
    IsBounded (univ : Set β) := by
  sorry

lemma Bornology.isBounded_graph_of_function [Bornology α] [Bornology β]
    {f : α → β} (hf : ∀ s, IsBounded s → IsBounded (f '' s)) :
    IsBounded {p : α × β | p.2 = f p.1} := by
  sorry

lemma Bornology.isBounded_preimage_graph_projection [Bornology α] [Bornology β]
    {f : α → β} :
    IsBounded {x : α | True} → IsBounded {p : α × β | p.2 = f p.1} := by
  sorry

lemma Bornology.isCobounded_univ_iff [Bornology α] :
    IsCobounded (univ : Set α) ↔ True := by
  sorry

lemma Bornology.isBounded_empty_iff [Bornology α] :
    IsBounded (∅ : Set α) ↔ True := by
  sorry

lemma Bornology.isBounded_insert_iff_forall [Bornology α] {x : α} {s : Set α} :
    IsBounded (insert x s) ↔ IsBounded s := by
  sorry

lemma Bornology.isBounded_diff_singleton [Bornology α] {x : α} {s : Set α}
    (hs : IsBounded s) :
    IsBounded (s \ {x}) := by
  sorry

lemma Bornology.isBounded_diff_finite [Bornology α] {s t : Set α}
    (hs : IsBounded s) (ht : t.Finite) :
    IsBounded (s \ t) := by
  sorry

lemma Bornology.isCobounded_union_finite [Bornology α] {s t : Set α}
    (hs : IsCobounded s) (ht : t.Finite) :
    IsCobounded (s ∪ t) := by
  sorry

lemma Bornology.isBounded_image_const [Bornology α β]
    (b : α) :
    IsBounded (Set.range (fun _ : β => b)) := by
  sorry

lemma Bornology.isBounded_comp_left [Bornology α β γ]
    [Bornology β] [Bornology γ] {f : β → γ} {g : α → β}
    (hf : (cobounded γ).comap f ≤ cobounded β)
    (hg : (cobounded β).comap g ≤ cobounded α)
    {s : Set α} (hs : IsBounded s) :
    IsBounded ((fun x => f (g x)) '' s) := by
  sorry

lemma Bornology.isBounded_comp_right [Bornology α β γ]
    [Bornology β] [Bornology γ] {f : α → β} {g : β → γ}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hg : (cobounded γ).comap g ≤ cobounded β)
    {s : Set α} (hs : IsBounded s) :
    IsBounded ((fun x => g (f x)) '' s) := by
  sorry

lemma Bornology.isBounded_restrict [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : t ⊆ s) :
    IsBounded t := by
  sorry

lemma Bornology.isCobounded_superset_iff [Bornology α]
    {s t : Set α} (hst : s ⊆ t) :
    IsCobounded t → IsCobounded s := by
  sorry

lemma Bornology.isBounded_subset_iff [Bornology α]
    {s t : Set α} (hst : s ⊆ t) :
    IsBounded t → IsBounded s := by
  sorry

lemma Bornology.isBounded_image_Union [Bornology α β]
    {f : α → β} {s : ι → Set α}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i, IsBounded (s i)) :
    IsBounded (f '' ⋃ i, s i) := by
  sorry

lemma Bornology.isBounded_preimage_Union [Bornology α β]
    {f : α → β} {s : ι → Set β}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i, IsBounded (s i)) :
    IsBounded (⋃ i, f ⁻¹' s i) := by
  sorry

lemma Bornology.isBounded_image_iUnion_subtype [Bornology α β]
    {f : α → β} {p : ι → Prop} {s : ∀ i, p i → Set α}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i hi, IsBounded (s i hi)) :
    IsBounded (f '' ⋃ (i) (hi : p i), s i hi) := by
  sorry

lemma Bornology.isBounded_preimage_iUnion_subtype [Bornology α β]
    {f : α → β} {p : ι → Prop} {s : ∀ i, p i → Set β}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i hi, IsBounded (s i hi)) :
    IsBounded (⋃ (i) (hi : p i), f ⁻¹' s i hi) := by
  sorry

lemma Bornology.isBounded_inter_union [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded ((s ∩ t) ∪ u) := by
  sorry

lemma Bornology.isBounded_union_inter [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded (s ∪ (t ∩ u)) := by
  sorry

lemma Bornology.isBounded_symmDiff [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsBounded t) :
    IsBounded (s ∆ t) := by
  sorry

lemma Bornology.isCobounded_symmDiff [Bornology α]
    {s t : Set α} (hs : IsCobounded s) (ht : IsCobounded t) :
    IsCobounded (s ∆ t) := by
  sorry

lemma Bornology.isBounded_image_equiv [Bornology α β]
    (e : α ≃ β)
    (h : cobounded β = (cobounded α).map e) {s : Set α} :
    IsBounded (e '' s) ↔ IsBounded s := by
  sorry

lemma Bornology.isCobounded_preimage_equiv [Bornology α β]
    (e : α ≃ β)
    (h : cobounded α = (cobounded β).comap e) {s : Set β} :
    IsCobounded (e ⁻¹' s) ↔ IsCobounded s := by
  sorry

lemma Bornology.isBounded_range_equiv [Bornology α β]
    (e : α ≃ β) :
    IsBounded (Set.range e) := by
  sorry

lemma Bornology.cobounded_le_iff_isBounded [Bornology α] [Bornology β]
    {f : α → β} :
    (cobounded β).comap f ≤ cobounded α ↔
      ∀ s, IsBounded s → IsBounded (f '' s) := by
  sorry

lemma Bornology.isBounded_of_image_preimage [Bornology α β]
    {f : α → β} {s : Set β}
    (hs : IsBounded (f ⁻¹' s)) (hmono : Monotone f) :
    IsBounded s := by
  sorry

lemma Bornology.isCobounded_of_image_preimage [Bornology α β]
    {f : α → β} {s : Set β}
    (hs : IsCobounded (f ⁻¹' s)) (hmono : Monotone f) :
    IsCobounded s := by
  sorry

lemma Bornology.isBounded_sInter_family [Bornology α]
    {S : ι → Set (Set α)} (hfin : ∀ i, (S i).Finite)
    (h : ∀ i s ∈ S i, IsBounded s) :
    IsBounded (⋂ i, ⋃₀ S i) := by
  sorry

lemma Bornology.isCobounded_sUnion_family [Bornology α]
    {S : ι → Set (Set α)} (hfin : ∀ i, (S i).Finite)
    (h : ∀ i s ∈ S i, IsCobounded s) :
    IsCobounded (⋃ i, ⋂₀ S i) := by
  sorry