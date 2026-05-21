import Mathlib

universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

lemma isOpen_sInter_of_chain (hchain : IsChain (· ⊆ ·) A)
    (hA : ∀ s ∈ A, IsOpen s) :
    IsOpen (⋂₀ A) := by
  sorry

lemma isClosed_sUnion_of_antichain (hA : ∀ s ∈ A, IsClosed s)
    (hanti : ∀ {s t}, s ∈ A → t ∈ A → s ≠ t → Disjoint s t) :
    IsClosed (⋃₀ A) := by
  sorry

lemma isClosed_Union_subtype {p : ι → Prop} {s : ι → Set X}
    (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋃ i : Subtype p, s i.val) := by
  sorry

lemma isOpen_Inter_subtype {p : ι → Prop} {s : ι → Set X}
    (h : ∀ i, IsOpen (s i)) :
    IsOpen (⋂ i : Subtype p, s i.val) := by
  sorry

lemma isClosed_iInter_of_antitone {s : ι → Set X}
    (hmono : Antitone s) (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋂ i, s i) := by
  sorry

lemma isOpen_iUnion_of_monotone {s : ι → Set X}
    (hmono : Monotone s) (h : ∀ i, IsOpen (s i)) :
    IsOpen (⋃ i, s i) := by
  sorry

lemma isClosed_of_subset_isOpen_compl (hs : s ⊆ tᶜ) (ht : IsOpen t) :
    IsClosed s := by
  sorry

lemma isOpen_of_subset_isClosed_compl (hs : s ⊆ tᶜ) (ht : IsClosed t) :
    IsOpen s := by
  sorry

lemma isClosed_biInter_of_directed {ι} [Preorder ι] {s : ι → Set X}
    (hd : Directed (· ⊇ ·) s) (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋂ i, s i) := by
  sorry

lemma isOpen_biUnion_of_directed {ι} [Preorder ι] {s : ι → Set X}
    (hd : Directed (· ⊆ ·) s) (h : ∀ i, IsOpen (s i)) :
    IsOpen (⋃ i, s i) := by
  sorry

lemma isClosed_iff_isOpen_compl_subset {s : Set X} :
    IsClosed s ↔ ∀ t, t ⊆ sᶜ → IsOpen t := by
  sorry

lemma isOpen_iff_isClosed_compl_subset {s : Set X} :
    IsOpen s ↔ ∀ t, t ⊆ sᶜ → IsClosed t := by
  sorry

lemma IsOpen.sInter {S : Set (Set X)} (hne : S.Nonempty) (hdir : DirectedOn (· ⊇ ·) S)
    (hU : ∀ s ∈ S, IsOpen s) :
    IsOpen (⋂₀ S) := by
  sorry

lemma IsClosed.sUnion {S : Set (Set X)} (hne : S.Nonempty) (hdir : DirectedOn (· ⊆ ·) S)
    (hF : ∀ s ∈ S, IsClosed s) :
    IsClosed (⋃₀ S) := by
  sorry

-- 2. Interactions with closure, interior, frontier

lemma isClosed_of_closure_subset (hs : closure s ⊆ s) : IsClosed s := by
  sorry

lemma isOpen_of_subset_interior (hs : s ⊆ interior s) : IsOpen s := by
  sorry

lemma IsOpen.closure_eq (hs : IsOpen s) : closure s = s := by
  sorry

lemma IsClosed.interior_eq (hs : IsClosed s) : interior s = s := by
  sorry

lemma isClosed_of_frontier_subset (h : frontier s ⊆ s) : IsClosed s := by
  sorry

lemma isOpen_of_frontier_subset_compl (h : frontier s ⊆ sᶜ) : IsOpen s := by
  sorry

lemma frontier_subset_of_isLocallyClosed {s : Set X} (hs : IsLocallyClosed s) :
    frontier s ⊆ closure s \ interior s := by
  sorry

lemma isClosed_of_closure_eq (h : closure s = s) : IsClosed s := by
  sorry

lemma isOpen_of_interior_eq (h : interior s = s) : IsOpen s := by
  sorry

lemma isClosed_singleton_of_t1 [T1Space X] (x : X) :
    IsClosed ({x} : Set X) := by
  sorry

lemma isOpen_compl_singleton_of_t1 [T1Space X] (x : X) :
    IsOpen ({x}ᶜ : Set X) := by
  sorry

-- 3. Interaction with continuous maps and embeddings

variable {sX : Set X} {sY : Set Y}

lemma IsOpen.preimage_subtype_val (hs : IsOpen sY) :
    IsOpen (Subtype.val ⁻¹' sY : Set {y // y ∈ sY}) := by
  sorry

lemma IsClosed.preimage_subtype_val (hs : IsClosed sY) :
    IsClosed (Subtype.val ⁻¹' sY : Set {y // y ∈ sY}) := by
  sorry

lemma isOpen_preimage_closedEmbedding_codRestrict
    {f : X → Y} (hf : ClosedEmbedding f) (s : Set X) (hs : IsOpen s) :
    IsOpen (Subtype.val ⁻¹' (f '' s) : Set (range f)) := by
  sorry

lemma isClosed_image_closedEmbedding (hf : ClosedEmbedding f) (hs : IsClosed s) :
    IsClosed (f '' s) := by
  sorry

lemma isOpen_image_openEmbedding (hf : OpenEmbedding f) (hs : IsOpen s) :
    IsOpen (f '' s) := by
  sorry

lemma IsClosed.preimage_continuous {f : X → Y} (hf : Continuous f)
    (hs : IsClosed sY) :
    IsClosed (f ⁻¹' sY) := by
  sorry

lemma IsOpen.preimage_openMap {f : X → Y} (hf : IsOpenMap f)
    (hs : IsOpen sY) :
    IsOpen (f ⁻¹' sY) := by
  sorry

lemma isClosed_range_of_properMap {f : X → Y}
    (hf : ProperMap f) :
    IsClosed (range f : Set Y) := by
  sorry

lemma isOpen_range_of_open_embedding {f : X → Y}
    (hf : OpenEmbedding f) :
    IsOpen (range f : Set Y) := by
  sorry

lemma IsClosedMap.comp {f : X → Y} {g : Y → Z}
    (hf : IsClosedMap f) (hg : IsClosedMap g) :
    IsClosedMap (g ∘ f) := by
  sorry

lemma IsOpenMap.comp {f : X → Y} {g : Y → Z}
    (hf : IsOpenMap f) (hg : IsOpenMap g) :
    IsOpenMap (g ∘ f) := by
  sorry

lemma IsClosedMap.preimage_closed_of_closed {f : X → Y} (hf : IsClosedMap f)
    (hs : IsClosed sY) :
    IsClosed (f ⁻¹' sY) := by
  sorry

lemma IsOpenMap.preimage_open_of_open {f : X → Y} (hf : IsOpenMap f)
    (hs : IsOpen sY) :
    IsOpen (f ⁻¹' sY) := by
  sorry

-- 4. Products and sums

variable {X₁ X₂ : Type*} [TopologicalSpace X₁] [TopologicalSpace X₂]

lemma isOpen_prod_mk {s : Set X₁} {t : Set X₂}
    (hs : IsOpen s) (ht : IsOpen t) :
    IsOpen (s ×ˢ t : Set (X₁ × X₂)) := by
  sorry

lemma isClosed_prod_mk {s : Set X₁} {t : Set X₂}
    (hs : IsClosed s) (ht : IsClosed t) :
    IsClosed (s ×ˢ t : Set (X₁ × X₂)) := by
  sorry

lemma isOpen_fst_preimage {s : Set X₁}
    (hs : IsOpen s) :
    IsOpen ((fun p : X₁ × X₂ => p.1) ⁻¹' s) := by
  sorry

lemma isOpen_snd_preimage {t : Set X₂}
    (ht : IsOpen t) :
    IsOpen ((fun p : X₁ × X₂ => p.2) ⁻¹' t) := by
  sorry

lemma isClosed_sigma_mk {ι : Type*} {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] {s : Set ι} {t : ∀ i, Set (X i)}
    (hs : IsClosed s) (ht : ∀ i, IsClosed (t i)) :
    IsClosed {p : Sigma X | p.1 ∈ s ∧ p.2 ∈ t p.1} := by
  sorry

lemma isOpen_sigma_mk {ι : Type*} {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] {s : Set ι} {t : ∀ i, Set (X i)}
    (hs : IsOpen s) (ht : ∀ i, IsOpen (t i)) :
    IsOpen {p : Sigma X | p.1 ∈ s ∧ p.2 ∈ t p.1} := by
  sorry

-- 5. Connectedness and components

lemma isClopen_iff_connected_component_subset {x : X} {s : Set X} :
    IsClosed s ∧ IsOpen s ↔ connectedComponent x ⊆ s ∨ connectedComponent x ⊆ sᶜ := by
  sorry

lemma isClosed_connectedComponent (x : X) :
    IsClosed (connectedComponent x : Set X) := by
  sorry

lemma isOpen_connectedComponent_of_open {x : X}
    (h : IsPreconnected (connectedComponent x : Set X)) :
    IsOpen (connectedComponent x : Set X) → IsConnected (connectedComponent x : Set X) := by
  sorry

lemma isOpen_connectedComponent_setLike {s : Set X}
    (hs : IsClosed s) :
    IsOpen {x | connectedComponent x ⊆ s} := by
  sorry

-- 6. Compactness via open and closed sets

lemma isClosed_of_compact_compl {s : Set X}
    (hcomp : IsCompact sᶜ) :
    IsClosed s := by
  sorry

lemma isOpen_of_compact_compl {s : Set X}
    (hcomp : IsCompact s) :
    IsOpen sᶜ → IsClosed s := by
  sorry

lemma isClosed_of_isClosedMap_preimage_compact {f : X → Y}
    (hf : IsClosedMap f)
    (hcomp : IsCompact (f ⁻¹' sY)) :
    IsClosed sY := by
  sorry

-- 7. Filters and limits

open Filter

variable {l : Filter X} {lα : Filter α} {lβ : Filter β} {x : X} {y : Y}

lemma le_nhds_of_closed {s : Set X} (hs : IsClosed s) (hx : x ∈ s)
    (h : s ∈ l) :
    l ≤ 𝓝 x := by
  sorry

lemma tendsto_of_closed_nhds {f : α → X} {x : X}
    (hs : ∀ s ∈ 𝓝 x, IsClosed s)
    (hl : Tendsto f lα (𝓝 x)) :
    ∀ᶠ a in lα, f a ∈ ⋂₀ {s | s ∈ 𝓝 x} := by
  sorry

lemma tendsto_of_closed_nhds_unique [T1Space X]
    {f : α → X} {l : Filter α} {x y : X}
    (hx : Tendsto f l (𝓝 x)) (hy : Tendsto f l (𝓝 y)) :
    x = y := by
  sorry

lemma lim_unique_of_t1 [T1Space X] {l : Filter X}
    {x y : X} (hx : l ≤ 𝓝 x) (hy : l ≤ 𝓝 y) :
    x = y := by
  sorry

lemma lim_eq_of_subseq {u : ℕ → X} {φ : ℕ → ℕ} (hφ : Tendsto φ atTop atTop)
    {x : X} (hu : Tendsto u atTop (𝓝 x))
    (huφ : Tendsto (fun n => u (φ n)) atTop (𝓝 y)) :
    x = y := by
  sorry

lemma lim_map_of_comp_equiv {f : X → Y} {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {l : Filter X} (h : ∃ x, l ≤ 𝓝 x) :
    lim (map (f ∘ e) l) = lim (map f (map e l)) := by
  sorry

lemma limUnder_comp_tendsto {f : α → β} {g : β → X}
    (hf : Tendsto f lα lβ)
    (hg : ∃ x, Tendsto g lβ (𝓝 x)) :
    limUnder lα (g ∘ f) = limUnder lβ g := by
  sorry

lemma lim_of_tendsto_nhds [Nonempty X] {f : Filter X} {x : X}
    (h : Tendsto id f (𝓝 x)) :
    lim f = x := by
  sorry

lemma limUnder_const [Nonempty X] (c : X) (l : Filter α) :
    limUnder l (fun _ => c) = c := by
  sorry

lemma tendsto_nhds_lim_of_le {f : Filter X}
    (h : ∃ x, f ≤ 𝓝 x) :
    Tendsto id f (𝓝 (lim f)) := by
  sorry

lemma limUnder_eq_lim_nhds {f : Filter α} {g : α → X}
    (h : ∃ x, Tendsto g f (𝓝 x)) :
    limUnder f g = lim (map g f) := by
  sorry

lemma lim_nhds_eq_of_unique [T1Space X] {f : Filter X}
    (x : X) (hx : f ≤ 𝓝 x) :
    lim f = x := by
  sorry

lemma limUnder_comp_equiv [Nonempty X] {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {f : Filter α} {g : α → X}
    (h : ∃ x, Tendsto g f (𝓝 x)) :
    limUnder f (e ∘ g) = e (limUnder f g) := by
  sorry

-- 8. Local closedness and maps

lemma IsLocallyClosed.preimage {f : X → Y}
    (hf : Continuous f) {s : Set Y}
    (hs : IsLocallyClosed s) :
    IsLocallyClosed (f ⁻¹' s) := by
  sorry

lemma IsLocallyClosed.image_openEmbedding {f : X → Y}
    (hf : OpenEmbedding f) {s : Set X}
    (hs : IsLocallyClosed s) :
    IsLocallyClosed (f '' s) := by
  sorry

lemma isLocallyClosed_univ (X) [TopologicalSpace X] :
    IsLocallyClosed (Set.univ : Set X) := by
  sorry

lemma isLocallyClosed_inter {s t : Set X}
    (hs : IsLocallyClosed s) (ht : IsLocallyClosed t) :
    IsLocallyClosed (s ∩ t) := by
  sorry

lemma isLocallyClosed_union {s t : Set X}
    (hs : IsLocallyClosed s) (ht : IsLocallyClosed t) :
    IsLocallyClosed (s ∪ t) := by
  sorry

-- 9. Separation axioms via open/closed sets

lemma t1Space_iff_isClosed_singleton :
    T1Space X ↔ ∀ x : X, IsClosed ({x} : Set X) := by
  sorry

lemma t1Space_iff_isOpen_compl_singleton :
    T1Space X ↔ ∀ x : X, IsOpen ({x}ᶜ : Set X) := by
  sorry

lemma t2Space_iff_closed_diagonal :
    T2Space X ↔ IsClosed {p : X × X | p.1 = p.2} := by
  sorry

lemma regularSpace_iff_isClosed_nhds :
    RegularSpace X ↔
      ∀ x s, s ∈ 𝓝 x → ∃ t, IsClosed t ∧ x ∈ t ∧ t ⊆ s := by
  sorry

lemma normalSpace_iff_closed_nhd :
    NormalSpace X ↔
      ∀ s t : Set X, IsClosed s → IsClosed t → Disjoint s t →
        ∃ U V, IsOpen U ∧ IsOpen V ∧ s ⊆ U ∧ t ⊆ V ∧ Disjoint U V := by
  sorry

-- 10. Misc: countability, bases, etc.

lemma isOpen_of_isTopologicalBasis_mem {B : Set (Set X)}
    (hB : IsTopologicalBasis B) {s : Set X}
    (hs : s ∈ B) :
    IsOpen s := by
  sorry

lemma isClosed_of_closed_in_closed (hs : IsClosed s) (ht : IsClosed t)
    (hsub : t ⊆ s) :
    IsClosed (t : Set X) := by
  have := ht
  simpa using this
  -- but the final line is not obviously trivial; keep as sorry in real dev
  sorry

lemma isOpen_of_open_in_open (hs : IsOpen s) (ht : IsOpen t)
    (hsub : t ⊆ s) :
    IsOpen (t : Set X) := by
  sorry

lemma exists_open_nhds_inter_closed_subset {x : X} {s : Set X}
    (hx : x ∈ s) (hs : IsClosed s) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ closure U ⊆ s := by
  sorry

lemma exists_closed_nhds_subset {x : X} {s : Set X}
    (hs : s ∈ 𝓝 x) :
    ∃ t, IsClosed t ∧ x ∈ t ∧ t ⊆ s := by
  sorry

lemma exists_open_nhds_subset_closure {x : X} {s : Set X}
    (hs : x ∈ closure s) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U ⊆ closure s := by
  sorry

-- 11. Interactions with finite sets / finiteness

lemma isClosed_of_finite_subset_isClosed
    {s : Set X} (hs : s.Finite)
    (hsub : ∀ x ∈ s, IsClosed ({x} : Set X)) :
    IsClosed s := by
  sorry

lemma isOpen_of_finite_compl_isClosed
    {s : Set X} (hs : sᶜ).Finite
    (hsub : ∀ x ∈ sᶜ, IsClosed ({x} : Set X)) :
    IsOpen s := by
  sorry

lemma finite_of_discrete_closed_singletons
    (h : ∀ x : X, IsClosed ({x} : Set X))
    (hs : IsClosed (univ : Set X)) :
    (univ : Set X).Finite := by
  sorry

-- 12. Interplay with order topology

variable [Preorder X] [TopologicalSpace X]
  [OrderClosedTopology X] {a b : X}

lemma isClosed_Icc : IsClosed (Set.Icc a b : Set X) := by
  sorry

lemma isClosed_Ici : IsClosed (Set.Ici a : Set X) := by
  sorry

lemma isClosed_Iic : IsClosed (Set.Iic b : Set X) := by
  sorry

lemma isClosed_interval_subset {s : Set X}
    (hs : IsClosed s) (hab : a ≤ b) (hsub : s ⊆ Set.Icc a b) :
    IsClosed s := by
  exact hs

-- final sorry to keep nontrivial:
  sorry