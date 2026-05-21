import Mathlib

variable {τ α β γ ι κ : Type*}

open Set Filter Topology Function omegaLimit

--------------------------------------------------------------------------------
-- Basic properties of `omegaLimit` for functions
--------------------------------------------------------------------------------

variable [TopologicalSpace β]

lemma omegaLimit_empty (f : Filter τ) (ϕ : τ → α → β) :
    ω f ϕ (∅ : Set α) = (⋂ u ∈ f, (∅ : Set β)) := by
  sorry

lemma omegaLimit_univ (f : Filter τ) (ϕ : τ → α → β) :
    ω f ϕ (Set.univ : Set α) = ⋂ u ∈ f, closure (ϕ '' u) := by
  sorry

lemma omegaLimit_eq_iInter_closure_image
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s = ⋂ u ∈ f, closure (⋃ x ∈ s, {ϕ u x}) := by
  sorry

lemma omegaLimit_subset_omegaLimit_of_subset_closure
    (f : Filter τ) (ϕ : τ → α → β) {s t : Set α}
    (h : s ⊆ {x | ϕ ⁻¹' (closure (ϕ '' (f.sets.biUnion fun u ↦ u)) ) x}) :
    ω f ϕ s ⊆ ω f ϕ t := by
  sorry

lemma omegaLimit_eq_of_image2_eq
    (f : Filter τ) (ϕ ψ : τ → α → β) (s : Set α)
    (h : ∀ᶠ u in f, image2 ϕ u s = image2 ψ u s) :
    ω f ϕ s = ω f ψ s := by
  sorry

lemma omegaLimit_eq_of_eqOn
    (f : Filter τ) (ϕ ψ : τ → α → β) (s : Set α)
    (h : ∀ᶠ u in f, EqOn (ϕ u) (ψ u) s) :
    ω f ϕ s = ω f ψ s := by
  sorry

lemma omegaLimit_mono_filter_left {f₁ f₂ : Filter τ}
    (ϕ : τ → α → β) (s : Set α)
    (hf : f₁ ≤ f₂) :
    ω f₁ ϕ s ⊆ ω f₂ ϕ s := by
  sorry

lemma omegaLimit_le_omegaLimit_principal
    (ϕ : τ → α → β) (s : Set α) (U : Set τ) :
    ω (Filter.principal U) ϕ s ⊆ ω Filter.cofinite ϕ s := by
  sorry

lemma omegaLimit_comap_subset
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) {m : τ → τ}
    (hf : Tendsto m f f) :
    ω (f.comap m) ϕ s ⊆ ω f ϕ s := by
  sorry

lemma subset_omegaLimit_closure
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s ⊆ ω f ϕ (closure s) := by
  sorry

lemma omegaLimit_image_preimage_comp
    (f : Filter τ) (ϕ : τ → α → β) (g : β → β) (s : Set α)
    (hg : Continuous g) :
    g '' ω f ϕ s ⊆ ω f (fun t x ↦ g (ϕ t x)) s := by
  sorry

lemma omegaLimit_preimage_image_comp
    (f : Filter τ) (ϕ : τ → α → β) (g : β → β) (s : Set α)
    (hg : Continuous g) :
    ω f (fun t x ↦ g (ϕ t x)) s ⊆ closure (g '' ω f ϕ s) := by
  sorry

lemma subset_omegaLimit_of_subset_closure_fw_image
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) (t : Set β)
    (h : ∀ᶠ u in f, image2 ϕ u s ⊆ closure t) :
    ω f ϕ s ⊆ closure t := by
  sorry

lemma subset_omegaLimit_iff
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) (t : Set β) :
    t ⊆ ω f ϕ s ↔
      ∀ y ∈ t, ∀ n ∈ 𝓝 y, ∃ᶠ u in f, (s ∩ ϕ u ⁻¹' n).Nonempty := by
  sorry

lemma omegaLimit_subset_omegaLimit_of_nhds_le
    (f : Filter τ) (ϕ : τ → α → β) {s t : Set α}
    (h : ∀ x ∈ s, ∀ᶠ u in f, ϕ u x ∈ closure (ϕ u '' t)) :
    ω f ϕ s ⊆ ω f ϕ t := by
  sorry

lemma omegaLimit_image_const
    (f : Filter τ) (b : β) (s : Set α) :
    ω f (fun _ _ : α => b) s = {b} := by
  sorry

lemma omegaLimit_image_subsingleton
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α)
    (h : (range fun t : τ × α => ϕ t.1 t.2).Subsingleton) :
    (ω f ϕ s).Subsingleton := by
  sorry

lemma omegaLimit_eq_closure_clusterPoints
    (f : Filter τ) [NeBot f] (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s =
      {y | ∀ n ∈ 𝓝 y, ∃ᶠ t in f, ∃ x ∈ s, ϕ t x ∈ n} := by
  sorry

lemma omegaLimit_eq_omegaLimit_of_isClosed
    (f : Filter τ) (ϕ : τ → α → β) {s t : Set α}
    (hs : IsClosed s) (ht : IsClosed t)
    (h : closure s = closure t) :
    ω f ϕ s = ω f ϕ t := by
  sorry

lemma omegaLimit_subset_closure_range
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s ⊆ closure (range fun p : τ × α => ϕ p.1 p.2) := by
  sorry

lemma omegaLimit_image2_subset_range
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s ⊆ closure (⋃ u ∈ f, image2 ϕ u s) := by
  sorry

lemma nonempty_omegaLimit_of_filter_le_nhds
    (f : Filter τ) [NeBot f] (ϕ : τ → α → β) (s : Set α)
    (hx : ∃ x ∈ s, ClusterPt (ϕ · x) f) :
    (ω f ϕ s).Nonempty := by
  sorry

lemma omegaLimit_subset_image_closure
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s ⊆ closure (⋃ u ∈ f, ϕ '' (u ×ˢ s)) := by
  sorry

--------------------------------------------------------------------------------
-- Interaction with products and projections
--------------------------------------------------------------------------------

variable [TopologicalSpace α] [TopologicalSpace γ]

lemma omegaLimit_prod
    (f : Filter τ) (ϕ₁ : τ → α → β) (ϕ₂ : τ → α → γ) (s : Set α) :
    ω f (fun t x ↦ (ϕ₁ t x, ϕ₂ t x)) s ⊆
      (ω f ϕ₁ s) ×ˢ (ω f ϕ₂ s) := by
  sorry

lemma omegaLimit_fst_subset
    (f : Filter τ) (ϕ : τ → α → β × γ) (s : Set α) :
    Prod.fst '' (ω f ϕ s) ⊆ ω f (fun t x ↦ (ϕ t x).1) s := by
  sorry

lemma omegaLimit_snd_subset
    (f : Filter τ) (ϕ : τ → α → β × γ) (s : Set α) :
    Prod.snd '' (ω f ϕ s) ⊆ ω f (fun t x ↦ (ϕ t x).2) s := by
  sorry

lemma omegaLimit_prod_equiv
    (f : Filter τ) (ϕ : τ → α → β × γ) (s : Set α)
    (hcont : ∀ t, Continuous (ϕ t)) :
    ω f ϕ s ⊆
      {p | p.1 ∈ ω f (fun t x ↦ (ϕ t x).1) s ∧
           p.2 ∈ ω f (fun t x ↦ (ϕ t x).2) s} := by
  sorry

--------------------------------------------------------------------------------
-- Interaction with continuous maps
--------------------------------------------------------------------------------

lemma omegaLimit_map_subset
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α)
    {δ : Type*} [TopologicalSpace δ] (g : β → δ) (hg : Continuous g) :
    g '' ω f ϕ s ⊆ ω f (fun t x ↦ g (ϕ t x)) s := by
  sorry

lemma omegaLimit_preimage_map
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α)
    {δ : Type*} [TopologicalSpace δ] (g : δ → β) (hg : Continuous g) :
    ω f (fun t x ↦ g (ϕ t x)) s ⊆ closure (g '' ω f ϕ s) := by
  sorry

lemma omegaLimit_comp_left
    (f : Filter τ) (ϕ : τ → α → β) (g : τ → τ) (hg : Tendsto g f f) (s : Set α) :
    ω f (fun t x ↦ ϕ (g t) x) s ⊆ ω f ϕ s := by
  sorry

lemma omegaLimit_comp_right
    (f : Filter τ) (ϕ : τ → α → β) (g : α → α) (hg : MapsTo g s s)
    (hcont : ∀ t, Continuous (fun x ↦ ϕ t (g x))) :
    ω f (fun t x ↦ ϕ t (g x)) s ⊆ ω f ϕ s := by
  sorry

lemma omegaLimit_restrict
    (f : Filter τ) (ϕ : τ → α → β) (s t : Set α) (h : s ⊆ t) :
    ω f (fun t x ↦ ϕ t x) s ⊆ ω f ϕ t := by
  sorry

lemma omegaLimit_subtype
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    omegaLimit f (fun t (x : s) => ϕ t x.1) Set.univ ⊆ ω f ϕ s := by
  sorry

--------------------------------------------------------------------------------
-- Characterizations via sequences (when τ = ℕ or ℝ)
--------------------------------------------------------------------------------

section Sequences

variable {τ} [TopologicalSpace τ]

lemma mem_omegaLimit_iff_tendsto_nat
    (ϕ : ℕ → α → β) (s : Set α) (y : β) :
    y ∈ ω Filter.atTop ϕ s ↔
      ∃ (t : ℕ → ℕ) (x : ℕ → α),
        (∀ n, x n ∈ s) ∧ Tendsto (fun n ↦ ϕ (t n) (x n)) atTop (𝓝 y) := by
  sorry

lemma mem_omegaLimit_iff_tendsto_real
    (ϕ : ℝ → α → β) (s : Set α) (y : β) :
    y ∈ ω Filter.atTop ϕ s ↔
      ∃ (t : ℕ → ℝ) (x : ℕ → α),
        (∀ n, x n ∈ s) ∧ Tendsto (fun n ↦ ϕ (t n) (x n)) atTop (𝓝 y) := by
  sorry

lemma mem_omegaLimit_iff_tendsto_nat_singleton
    (ϕ : ℕ → α → β) (x : α) (y : β) :
    y ∈ ω Filter.atTop ϕ {x} ↔
      ∃ t : ℕ → ℕ, Tendsto (fun n ↦ ϕ (t n) x) atTop (𝓝 y) := by
  sorry

lemma mem_omegaLimit_iff_tendsto_real_singleton
    (ϕ : ℝ → α → β) (x : α) (y : β) :
    y ∈ ω Filter.atTop ϕ {x} ↔
      ∃ t : ℕ → ℝ, Tendsto (fun n ↦ ϕ (t n) x) atTop (𝓝 y) := by
  sorry

end Sequences

--------------------------------------------------------------------------------
-- Topological / measure-theoretic size of ω-limit sets
--------------------------------------------------------------------------------

section Size

variable [TopologicalSpace α]

lemma omegaLimit_subset_isClosed_invariant
    (f : Filter τ) (ϕ : τ → α → α) (s : Set α)
    (hcont : ∀ t, Continuous (ϕ t))
    (hinv : ∀ t, MapsTo (ϕ t) s s) :
    ω f ϕ s ⊆ {x | ∀ t, ϕ t x ∈ closure (ω f ϕ s)} := by
  sorry

lemma omegaLimit_union_isClosed
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    IsClosed (ω f ϕ s) := by
  sorry

lemma omegaLimit_nonempty_of_clusterPt
    (f : Filter τ) [NeBot f] (ϕ : τ → α → β) (s : Set α)
    (x : α) (hx : x ∈ s)
    (y : β) (hy : MapClusterPt y f fun t => ϕ t x) :
    y ∈ ω f ϕ s := by
  sorry

lemma omegaLimit_closed_ball_subset
    {E : Type*} [NormedAddCommGroup E] [TopologicalSpace α]
    (f : Filter τ) (ϕ : τ → α → E) (s : Set α)
    (R : ℝ) (hR : 0 ≤ R)
    (hbounded : ∀ᶠ t in f, ∀ x ∈ s, ‖ϕ t x‖ ≤ R) :
    ω f ϕ s ⊆ closedBall 0 R := by
  sorry

lemma omegaLimit_bounded_norm
    {E : Type*} [NormedAddCommGroup E] [TopologicalSpace α]
    (f : Filter τ) (ϕ : τ → α → E) (s : Set α)
    (hbounded : ∀ᶠ t in f, ∃ R, ∀ x ∈ s, ‖ϕ t x‖ ≤ R) :
    Bornology.IsBounded (ω f ϕ s) := by
  sorry

end Size

--------------------------------------------------------------------------------
-- ω-limit and monotone families of sets
--------------------------------------------------------------------------------

section Monotone

variable [TopologicalSpace α]

lemma omegaLimit_iUnion_mono
    (f : Filter τ) (ϕ : τ → α → β) (s : ℕ → Set α)
    (hmono : Monotone s) :
    ω f ϕ (⋃ n, s n) = ⋃ n, ω f ϕ (s n) := by
  sorry

lemma omegaLimit_iInter_antitone
    (f : Filter τ) (ϕ : τ → α → β) (s : ℕ → Set α)
    (hmono : Antitone s) :
    ω f ϕ (⋂ n, s n) ⊆ ⋂ n, ω f ϕ (s n) := by
  sorry

end Monotone

--------------------------------------------------------------------------------
-- Interaction with Flow (monoid actions)
--------------------------------------------------------------------------------

section FlowMonoid

variable {τ} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
variable {α} [TopologicalSpace α]

namespace Flow

variable (f : Filter τ) (ϕ : Flow τ α) (s : Set α)

lemma omegaLimit_subset_invariantClosure
    (hf : ∀ t, Tendsto (t + ·) f f) :
    ω f ϕ s ⊆ closure (⋃ t : τ, ϕ t '' ω f ϕ s) := by
  sorry

lemma omegaLimit_isClosedInvariant
    (hf : ∀ t, Tendsto (t + ·) f f) :
    IsClosed {x | ∀ t, ϕ t x ∈ ω f ϕ s} := by
  sorry

lemma subset_omegaLimit_of_orbit_closure
    (hf : ∀ t, Tendsto (t + ·) f f)
    (x : α) (hx : x ∈ s)
    (hy : ∀ n : Set α, IsClosed n → (∀ t, ϕ t x ∈ n) → ω f ϕ s ⊆ n) :
    ω f ϕ {x} ⊆ ω f ϕ s := by
  sorry

lemma omegaLimit_subset_omegaLimit_image
    (hf : ∀ t, Tendsto (t + ·) f f) (s t : Set α)
    (h : t ⊆ ⋃ u : τ, ϕ u '' s) :
    ω f ϕ t ⊆ ω f ϕ s := by
  sorry

lemma omegaLimit_eq_omegaLimit_closure
    (hf : ∀ t, Tendsto (t + ·) f f) (s : Set α) :
    ω f ϕ (closure s) = ω f ϕ s := by
  sorry

lemma omegaLimit_subset_minimal_invariant_closed
    (hf : ∀ t, Tendsto (t + ·) f f)
    {A : Set α} (hA_closed : IsClosed A)
    (hA_inv : ∀ t, MapsTo (ϕ t) A A)
    (hA : s ⊆ A) :
    ω f ϕ s ⊆ A := by
  sorry

lemma omegaLimit_eq_Inter_closed_invariant_superset
    (hf : ∀ t, Tendsto (t + ·) f f) (s : Set α) :
    ω f ϕ s =
      ⋂ (A : Set α), {A | IsClosed A ∧ (∀ t, MapsTo (ϕ t) A A) ∧ s ⊆ A}.choose := by
  sorry

end Flow

end FlowMonoid

--------------------------------------------------------------------------------
-- ω-limit for flows by a group
--------------------------------------------------------------------------------

section FlowGroup

variable {τ} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
variable {α} [TopologicalSpace α]

namespace Flow

variable (f : Filter τ) (ϕ : Flow τ α) (s : Set α)

lemma omegaLimit_eq_omegaLimit_image_neg
    (hf : ∀ t : τ, Tendsto (t + ·) f f) :
    ω f ϕ s = ω f ϕ (⋃ t : τ, ϕ t '' s) := by
  sorry

lemma omegaLimit_subset_recurrent
    (hf : ∀ t : τ, Tendsto (t + ·) f f) :
    ω f ϕ s ⊆ {x | ∀ n ∈ 𝓝 x, ∀ᶠ t in f, ϕ t x ∈ n} := by
  sorry

lemma omegaLimit_minimal_closed_invariant
    (hf : ∀ t, Tendsto (t + ·) f f) :
    IsClosed (ω f ϕ s) ∧
      (∀ t, MapsTo (ϕ t) (ω f ϕ s) (ω f ϕ s)) ∧
      (∀ A, IsClosed A → (∀ t, MapsTo (ϕ t) A A) → s ⊆ A → ω f ϕ s ⊆ A) := by
  sorry

lemma omegaLimit_eq_iInter_orbit_closure
    (hf : ∀ t, Tendsto (t + ·) f f) :
    ω f ϕ s =
      ⋂ x ∈ s, closure (range fun t : τ => ϕ t x) := by
  sorry

lemma omegaLimit_singleton_eq_orbit_cluster
    (hf : ∀ t, Tendsto (t + ·) f f) (x : α) :
    ω f ϕ {x} =
      {y | ∀ n ∈ 𝓝 y, ∃ᶠ t in f, ϕ t x ∈ n} := by
  sorry

lemma omegaLimit_eq_union_omegaLimit_singleton
    (hf : ∀ t, Tendsto (t + ·) f f) :
    ω f ϕ s = ⋃ x ∈ s, ω f ϕ {x} := by
  sorry

end Flow

end FlowGroup

--------------------------------------------------------------------------------
-- Miscellaneous structural lemmas
--------------------------------------------------------------------------------

section Misc

variable [TopologicalSpace α]

lemma omegaLimit_preimage_subset_preimage
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) (t : Set β) :
    ϕ ⁻¹' (ω f ϕ s) ⊆ ϕ ⁻¹' t ∪ {x | ϕ (Classical.choice (Classical.decEq τ)) x ∉ t} := by
  sorry

lemma omegaLimit_eq_empty_iff
    (f : Filter τ) [NeBot f] (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s = ∅ ↔
      ∀ y, ∃ n ∈ 𝓝 y, ∀ᶠ t in f, (s ∩ ϕ t ⁻¹' n) = ∅ := by
  sorry

lemma omegaLimit_disjoint_of_subset
    (f : Filter τ) (ϕ : τ → α → β) (s t : Set α)
    (hdisj : Disjoint (closure s) (closure t)) :
    Disjoint (ω f ϕ s) (ω f ϕ t) := by
  sorry

lemma omegaLimit_subset_of_closed_of_dense
    (f : Filter τ) (ϕ : τ → α → β) (s t : Set α)
    (hclosed : IsClosed t) (hdense : closure s ⊆ t) :
    ω f ϕ s ⊆ ω f ϕ t := by
  sorry

lemma omegaLimit_closed_of_compact
    [CompactSpace β] (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    IsClosed (ω f ϕ s) := by
  sorry

lemma omegaLimit_compact_of_compact_space
    [CompactSpace β] (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    IsCompact (ω f ϕ s) := by
  sorry

lemma omegaLimit_eq_iInter_closure_image_univ
    [CompactSpace β] (f : Filter τ) (ϕ : τ → α → β) :
    ω f ϕ Set.univ = ⋂ u ∈ f, closure (ϕ '' u) := by
  sorry

lemma omegaLimit_closed_of_tendsto
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α)
    (h : ∀ x ∈ s, ∃ y, Tendsto (fun t => ϕ t x) f (𝓝 y)) :
    IsClosed (ω f ϕ s) := by
  sorry

lemma omegaLimit_eq_Inter_nhds
    (f : Filter τ) (ϕ : τ → α → β) (s : Set α) :
    ω f ϕ s =
      {y | ∀ n ∈ 𝓝 y, ∀ᶠ t in f, (ϕ t '' s ∩ n).Nonempty} := by
  sorry

lemma omegaLimit_singleton_eq_cluster_set
    (f : Filter τ) (ϕ : τ → α → β) (x : α) :
    ω f ϕ {x} =
      {y | MapClusterPt y f fun t => ϕ t x} := by
  sorry

end Misc