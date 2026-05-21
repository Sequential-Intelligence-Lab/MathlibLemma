import Mathlib

/-
Invariant and forward invariant sets
-/

lemma IsInvariant.inter {τ α} (ϕ : τ → α → α) (s t : Set α)
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) :
    IsInvariant ϕ (s ∩ t) := by
  sorry

lemma IsInvariant.union {τ α} (ϕ : τ → α → α) (s t : Set α)
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) :
    IsInvariant ϕ (s ∪ t) := by
  sorry

lemma IsInvariant.sInter {τ α} (ϕ : τ → α → α) (𝒮 : Set (Set α))
    (h𝒮 : ∀ s ∈ 𝒮, IsInvariant ϕ s) :
    IsInvariant ϕ (⋂₀ 𝒮) := by
  sorry

lemma IsInvariant.iInter {τ α ι} (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsInvariant ϕ (s i)) :
    IsInvariant ϕ (⋂ i, s i) := by
  sorry

lemma IsInvariant.sUnion {τ α} (ϕ : τ → α → α) (𝒮 : Set (Set α))
    (h𝒮 : ∀ s ∈ 𝒮, IsInvariant ϕ s) :
    IsInvariant ϕ (⋃₀ 𝒮) := by
  sorry

lemma IsInvariant.iUnion {τ α ι} (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsInvariant ϕ (s i)) :
    IsInvariant ϕ (⋃ i, s i) := by
  sorry

lemma IsForwardInvariant.inter {τ α} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (s t : Set α)
    (hs : IsForwardInvariant ϕ s) (ht : IsForwardInvariant ϕ t) :
    IsForwardInvariant ϕ (s ∩ t) := by
  sorry

lemma IsForwardInvariant.union {τ α} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (s t : Set α)
    (hs : IsForwardInvariant ϕ s) (ht : IsForwardInvariant ϕ t) :
    IsForwardInvariant ϕ (s ∪ t) := by
  sorry

lemma IsForwardInvariant.sInter {τ α} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (𝒮 : Set (Set α))
    (h𝒮 : ∀ s ∈ 𝒮, IsForwardInvariant ϕ s) :
    IsForwardInvariant ϕ (⋂₀ 𝒮) := by
  sorry

lemma IsForwardInvariant.iInter {τ α ι} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsForwardInvariant ϕ (s i)) :
    IsForwardInvariant ϕ (⋂ i, s i) := by
  sorry

lemma IsForwardInvariant.sUnion {τ α} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (𝒮 : Set (Set α))
    (h𝒮 : ∀ s ∈ 𝒮, IsForwardInvariant ϕ s) :
    IsForwardInvariant ϕ (⋃₀ 𝒮) := by
  sorry

lemma IsForwardInvariant.iUnion {τ α ι} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsForwardInvariant ϕ (s i)) :
    IsForwardInvariant ϕ (⋃ i, s i) := by
  sorry

lemma IsInvariant.preimage {τ α β} (ϕ : τ → α → α) (f : β → α)
    (s : Set α) (hs : IsInvariant ϕ s)
    (hf : ∀ t, MapsTo (ϕ t ∘ f) (f ⁻¹' s) (f ⁻¹' s)) :
    IsInvariant ϕ (f ⁻¹' s) := by
  sorry

lemma IsInvariant.image_of_surjective {τ α β}
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsInvariant ϕ s) :
    IsInvariant ψ (f '' s) := by
  sorry

lemma IsForwardInvariant.image_of_surjective {τ α β}
    [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsForwardInvariant ϕ s) :
    IsForwardInvariant ψ (f '' s) := by
  sorry

lemma IsInvariant_comap_subtype_val {τ α} (ϕ : τ → α → α) (s : Set α)
    (hs : IsInvariant ϕ s) :
    IsInvariant (fun t x : s => ⟨ϕ t x, hs t x.property⟩) (Set.univ : Set s) := by
  sorry

lemma IsInvariant.subset {τ α} {ϕ : τ → α → α} {s t : Set α}
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) (hsub : s ⊆ t) :
    s = t := by
  sorry

lemma IsForwardInvariant.mono {τ α} [Preorder τ] [Zero τ]
    {ϕ : τ → α → α} {s t : Set α}
    (hs : IsForwardInvariant ϕ s) (hst : s ⊆ t)
    (ht : ∀ ⦃u⦄, 0 ≤ u → MapsTo (ϕ u) t t) :
    IsForwardInvariant ϕ s := by
  sorry

lemma IsInvariant_iff_subset_preimage {τ α} (ϕ : τ → α → α) (s : Set α) :
    IsInvariant ϕ s ↔ ∀ t, s ⊆ (ϕ t) ⁻¹' s := by
  sorry

lemma IsInvariant.comp_left {τ σ α} (ϕ : τ → α → α) (ψ : σ → τ)
    (s : Set α) (h : IsInvariant ϕ s) :
    IsInvariant (fun t => ϕ (ψ t)) s := by
  sorry

lemma IsForwardInvariant.comp_left {τ σ α}
    [Preorder τ] [Zero τ] [Preorder σ] [Zero σ]
    (ϕ : τ → α → α) (ψ : σ → τ)
    (hψ : ∀ t, 0 ≤ t → 0 ≤ ψ t)
    (s : Set α) (h : IsForwardInvariant ϕ s) :
    IsForwardInvariant (fun t => ϕ (ψ t)) s := by
  sorry

lemma IsInvariant.preimage_flow_map {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (s : Set β) (hs : IsInvariant ψ s) :
    IsInvariant ϕ (π ⁻¹' s) := by
  sorry

lemma IsForwardInvariant.preimage_flow_map {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [Preorder τ] [Zero τ]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (s : Set β) (hs : IsForwardInvariant ψ s) :
    IsForwardInvariant ϕ (π ⁻¹' s) := by
  sorry

lemma IsInvariant.image_eq_self_of_surjective {τ α β}
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsInvariant ϕ s) :
    f '' s = ⋂ t : τ, ψ t ⁻¹' (f '' s) := by
  sorry

lemma IsForwardInvariant.closure {τ α}
    [TopologicalSpace α] [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) {s : Set α}
    (hs : IsForwardInvariant ϕ s)
    (hcont : ∀ t, Continuous (ϕ t)) :
    IsForwardInvariant ϕ (closure s) := by
  sorry

lemma IsInvariant.closure {τ α}
    [TopologicalSpace α]
    (ϕ : τ → α → α) {s : Set α}
    (hs : IsInvariant ϕ s)
    (hcont : ∀ t, Continuous (ϕ t)) :
    IsInvariant ϕ (closure s) := by
  sorry

lemma IsInvariant.interior {τ α}
    [TopologicalSpace α]
    (ϕ : τ → α → α) {s : Set α}
    (hs : IsInvariant ϕ s)
    (hopen : ∀ t, IsOpenMap (ϕ t)) :
    IsInvariant ϕ (interior s) := by
  sorry

lemma IsForwardInvariant.interior {τ α}
    [TopologicalSpace α] [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) {s : Set α}
    (hs : IsForwardInvariant ϕ s)
    (hopen : ∀ t, IsOpenMap (ϕ t)) :
    IsForwardInvariant ϕ (interior s) := by
  sorry

lemma IsForwardInvariant.comp_right {τ α β}
    [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (f : α → β) (s : Set β)
    (hf : ∀ t, MapsTo (f ∘ ϕ t) (f ⁻¹' s) s)
    (hs : IsForwardInvariant ϕ (f ⁻¹' s)) :
    IsForwardInvariant (fun t b => f (ϕ t (Classical.choice ?h))) s := by
  sorry

/-
Flows: basic properties
-/

lemma Flow.comp_apply {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (t : τ) :
    (ϕ.toFun t) = ϕ t := by
  rfl

lemma Flow.map_add_left {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (t₁ t₂ : τ) :
    ϕ (t₁ + t₂) = fun x => ϕ t₁ (ϕ t₂ x) := by
  sorry

lemma Flow.map_nsmul {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] [SMul ℕ τ] [IsScalarTower ℕ τ τ]
    (ϕ : Flow τ α) (n : ℕ) (t : τ) (x : α) :
    ϕ (n • t) x = (Nat.rec x (fun _ y => ϕ t y) n) := by
  sorry

lemma Flow.map_add_nsmul {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] [SMul ℕ τ] [IsScalarTower ℕ τ τ]
    (ϕ : Flow τ α) (n : ℕ) (t u : τ) (x : α) :
    ϕ (t + n • u) x = Nat.rec (ϕ t x) (fun _ y => ϕ u y) n := by
  sorry

lemma Flow.map_add_iterate {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (t : τ) (x : α) (n : ℕ) :
    (Nat.rec x (fun _ y => ϕ t y) n) = (fun m => ϕ (m • t) x) n := by
  sorry

lemma Flow.comp_flow {τ α}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ ψ : Flow τ α)
    (h : ∀ t x, ϕ t (ψ t x) = ψ t (ϕ t x)) :
    Flow τ α := by
  -- constructing diagonal composition flow, example lemma statement
  classical
  refine
    { toFun := fun t x => ϕ t (ψ t x)
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

lemma Flow.comp_left {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β) (f : β → α)
    (hsem : ∀ t, Function.Semiconj f (ψ t) (ϕ t)) :
    Flow τ β := by
  classical
  refine
    { toFun := fun t y => Classical.choose ?h t y
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

lemma Flow.comp_right {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β) (f : α → β)
    (hsem : ∀ t, Function.Semiconj f (ϕ t) (ψ t)) :
    Flow τ α := by
  classical
  refine
    { toFun := fun t x => Classical.choose ?h t x
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

lemma Flow.fromIter_isInvariant {α} [TopologicalSpace α]
    (g : α → α) (hg : Continuous g) (s : Set α)
    (hs : MapsTo g s s) :
    IsInvariant (Flow.fromIter (α:=α) hg) s := by
  sorry

lemma Flow.fromIter_isForwardInvariant {α}
    [TopologicalSpace α] (g : α → α) (hg : Continuous g)
    (s : Set α) (hs : MapsTo g s s) :
    IsForwardInvariant (Flow.fromIter (α:=α) hg) s := by
  sorry

lemma Flow.iter_fromIter_eq {α} [TopologicalSpace α]
    (g : α → α) (hg : Continuous g) (n : ℕ) :
    (Flow.fromIter (α:=α) hg) n = g^[n] := by
  sorry

lemma Flow.fromIter_orbit_eq {α} [TopologicalSpace α]
    (g : α → α) (hg : Continuous g) (x : α) :
    (Flow.orbit (Flow.fromIter (α:=α) hg) x) = {y | ∃ n, g^[n] x = y} := by
  sorry

lemma Flow.map_zero_id' {τ α}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    ∀ x, ϕ 0 x = x := by
  intro x; simpa using ϕ.map_zero' x

lemma Flow.comp_equiv {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (e : α ≃ₜ β) :
    Flow τ β := by
  classical
  refine
    { toFun := fun t y => e (ϕ t (e.symm y))
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

lemma Flow.comp_equiv_semiconj {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (e : α ≃ₜ β) :
    Flow.IsSemiconjugacy e ϕ (ϕ.comp_equiv e) := by
  sorry

lemma Flow.comp_equiv_factor {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (e : α ≃ₜ β) :
    Flow.IsFactorOf (ϕ.comp_equiv e) ϕ := by
  sorry

lemma Flow.isSemiconjugacy_invariant_image
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (s : Set α) (hs : IsInvariant ϕ s) :
    IsInvariant ψ (π '' s) := by
  sorry

lemma Flow.isSemiconjugacy_forwardInvariant_image
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    [Preorder τ] [Zero τ]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (s : Set α) (hs : IsForwardInvariant ϕ s) :
    IsForwardInvariant ψ (π '' s) := by
  sorry

lemma Flow.orbit_isInvariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (x : α) :
    IsInvariant ϕ (Flow.orbit ϕ x) := by
  simpa using Flow.isInvariant_orbit (ϕ:=ϕ) x

lemma Flow.orbit_subset_invariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) {s : Set α} (hs : IsInvariant ϕ s) {x : α}
    (hx : x ∈ s) :
    Flow.orbit ϕ x ⊆ s := by
  sorry

lemma Flow.forwardOrbit_subset_invariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) {s : Set α} (hs : IsForwardInvariant ϕ s)
    {x : α} (hx : x ∈ s) :
    Flow.forwardOrbit ϕ x ⊆ s := by
  sorry

lemma Flow.orbit_univ_invariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    IsInvariant ϕ (Set.univ : Set α) := by
  intro t x hx; trivial

lemma Flow.orbit_singleton_invariant
    {τ α} [TopologicalSpace τ] [AddCommMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (x : α) :
    IsInvariant ϕ (Flow.orbit ϕ x) := by
  simpa using ϕ.isInvariant_orbit x

lemma Flow.orbit_eq_univ_of_transitive
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α)
    (htrans : ∀ x y, ∃ t, ϕ t x = y) (x : α) :
    Flow.orbit ϕ x = Set.univ := by
  sorry

lemma Flow.orbit_eq_orbit_of_mem
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) {x y : α} (hy : y ∈ Flow.orbit ϕ x) :
    Flow.orbit ϕ y = Flow.orbit ϕ x := by
  sorry

lemma Flow.forwardOrbit_mono
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) {x y : α}
    (hxy : y ∈ Flow.forwardOrbit ϕ x) :
    Flow.forwardOrbit ϕ y ⊆ Flow.forwardOrbit ϕ x := by
  sorry

lemma Flow.orbit_closure_invariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α) :
    IsInvariant ϕ (closure (Flow.orbit ϕ x)) := by
  sorry

lemma Flow.forwardOrbit_closure_forwardInvariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (x : α) :
    IsForwardInvariant ϕ (closure (Flow.forwardOrbit ϕ x)) := by
  sorry

lemma Flow.orbit_closed_of_proper
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α)
    (hproper : ∀ t, IsClosedMap (ϕ t)) :
    IsClosed (Flow.orbit ϕ x) := by
  sorry

lemma Flow.forwardOrbit_closed_of_proper_nonneg
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (x : α)
    (hproper : ∀ t, 0 ≤ t → IsClosedMap (ϕ t)) :
    IsClosed (Flow.forwardOrbit ϕ x) := by
  sorry

lemma Flow.image_orbit
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ) (x : α) :
    π '' Flow.orbit ϕ x ⊆ Flow.orbit ψ (π x) := by
  sorry

lemma Flow.image_forwardOrbit
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ) (x : α) :
    π '' Flow.forwardOrbit ϕ x ⊆ Flow.forwardOrbit ψ (π x) := by
  sorry

lemma Flow.comp_time_change
    {τ σ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace σ] [AddMonoid σ] [ContinuousAdd σ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (θ : Flow σ τ)
    (hmono : ∀ s t, s ≤ t → ∀ x, θ s x ≤ θ t x) :
    Flow σ α := by
  classical
  refine
    { toFun := fun s x => ϕ (θ s 0) x
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

/-
Semiconjugacy and factors
-/

lemma Flow.IsSemiconjugacy.comp_right'
    {τ α β γ} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    (ϕ : Flow τ α) (ψ : Flow τ β) (χ : Flow τ γ)
    {π : α → β} {ρ : β → γ}
    (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (hρ : Flow.IsSemiconjugacy ρ ψ χ) :
    Flow.IsSemiconjugacy (ρ ∘ π) ϕ χ := by
  simpa using hπ.comp (ψ:=ψ) (χ:=χ) hρ

lemma Flow.IsSemiconjugacy.injective_of_orbit_eq
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (h : ∀ x, Flow.orbit ψ (π x) = Set.image π (Flow.orbit ϕ x)) :
    Function.Injective π := by
  sorry

lemma Flow.IsFactorOf.trans'
    {τ α β γ} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    {ϕ : Flow τ α} {ψ : Flow τ β} {χ : Flow τ γ}
    (h₁ : Flow.IsFactorOf ψ ϕ) (h₂ : Flow.IsFactorOf χ ψ) :
    Flow.IsFactorOf χ ϕ := by
  simpa using Flow.IsFactorOf.trans (ϕ:=χ) (ψ:=ψ) (χ:=ϕ) h₂ h₁

lemma Flow.IsFactorOf.of_isSemiconjugacy_injective
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (hinj : Function.Injective π) :
    Flow.IsFactorOf ψ ϕ := by
  exact hπ.isFactorOf

lemma Flow.IsFactorOf.comp_equiv_left
    {τ α β γ}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    (ϕ : Flow τ α) (ψ : Flow τ β) (χ : Flow τ γ)
    (e : β ≃ₜ γ)
    (h : Flow.IsFactorOf ψ ϕ) :
    Flow.IsFactorOf (ψ.comp_equiv e) ϕ := by
  sorry

lemma Flow.IsFactorOf.comp_equiv_right
    {τ α β γ}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    (ϕ : Flow τ α) (ψ : Flow τ β) (χ : Flow τ γ)
    (e : α ≃ₜ γ)
    (h : Flow.IsFactorOf ψ ϕ) :
    Flow.IsFactorOf ψ (ϕ.comp_equiv e) := by
  sorry

lemma Flow.IsSemiconjugacy.surjective_orbit_map
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ) (x : α) :
    Set.SurjOn π (Flow.orbit ϕ x) (Flow.orbit ψ (π x)) := by
  sorry

lemma Flow.IsSemiconjugacy.surjective_forwardOrbit_map
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ) (x : α) :
    Set.SurjOn π (Flow.forwardOrbit ϕ x) (Flow.forwardOrbit ψ (π x)) := by
  sorry

/-
Group actions and time reversal for flows on groups
-/

lemma Flow.reverse_reverse
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    ϕ.reverse.reverse = ϕ := by
  ext t x; simp [Flow.reverse, Flow.map_add]

lemma Flow.reverse_isInvariant
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ.reverse s ↔ IsInvariant ϕ s := by
  sorry

lemma Flow.reverse_orbit_eq
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α) :
    Flow.orbit ϕ.reverse x = Flow.orbit ϕ x := by
  sorry

lemma Flow.reverse_forwardOrbit_eq_orbit
    {τ α} [LinearOrderedAddCommGroup τ] [TopologicalSpace τ]
    [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α) :
    Flow.forwardOrbit ϕ.reverse x = Flow.orbit ϕ x := by
  sorry

lemma Flow.image_eq_preimage_homeomorph
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (t : τ) (s : Set α) :
    ϕ t '' s = (ϕ.toHomeomorph t) '' s := by
  sorry

lemma Flow.isInvariant_iff_preimage_eq
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ s ↔ ∀ t, ϕ t ⁻¹' s = s := by
  sorry

lemma Flow.isInvariant_iff_closedImage
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ s ↔
      (∀ t, ϕ t '' s = s) := by
  simpa using ϕ.isInvariant_iff_image_eq s

/-
More interaction with topology: continuity and closed / open maps
-/

lemma Flow.continuous_eval
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (t : τ) :
    Continuous (fun x => ϕ t x) := by
  simpa using ϕ.continuous_toFun t

lemma Flow.continuous_uncurry'
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    Continuous fun p : τ × α => ϕ p.1 p.2 := by
  simpa [Function.uncurry] using ϕ.cont'

lemma Flow.isClosed_orbit_of_proper
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α)
    (hclosed : ∀ t, IsClosedMap (ϕ t)) (x : α) :
    IsClosed (Flow.orbit ϕ x) := by
  sorry

lemma Flow.isClosed_forwardOrbit_of_proper
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α)
    (hclosed : ∀ t, 0 ≤ t → IsClosedMap (ϕ t))
    (x : α) :
    IsClosed (Flow.forwardOrbit ϕ x) := by
  sorry

lemma Flow.isOpen_orbit_of_openMap
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α)
    (hopen : ∀ t, IsOpenMap (ϕ t)) (x : α) :
    IsOpen (Flow.orbit ϕ x) := by
  sorry

lemma Flow.isOpen_forwardOrbit_of_openMap
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α)
    (hopen : ∀ t, 0 ≤ t → IsOpenMap (ϕ t))
    (x : α) :
    IsOpen (Flow.forwardOrbit ϕ x) := by
  sorry

/-
Miscellaneous compatibility lemmas
-/

lemma Flow.restrict_invariant_eq
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) {s : Set α} (hs : IsInvariant ϕ s)
    (t : τ) :
    (ϕ.restrict hs t : s → s) = (fun x => ⟨ϕ t x, hs t x.property⟩) := by
  rfl

lemma Flow.restrict_orbit_eq_subtype
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) (hs : IsInvariant ϕ s) (x : s) :
    Flow.orbit (ϕ.restrict hs) x =
      {y : s | ∃ t, ϕ t x ∈ s ∧ (ϕ t x = y)} := by
  sorry

lemma Flow.restrictNonneg_orbit_eq
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (x : α) :
    Flow.orbit ϕ.restrictNonneg x = Flow.forwardOrbit ϕ x := by
  rfl

lemma Flow.restrictAddSubmonoid_orbit
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (S : AddSubmonoid τ) (x : α) :
    Flow.orbit (ϕ.restrictAddSubmonoid S) x =
      {y | ∃ t : S, ϕ t x = y} := by
  rfl