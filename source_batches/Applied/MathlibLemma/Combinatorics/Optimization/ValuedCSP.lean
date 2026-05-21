import Mathlib

variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/

lemma le_of_lt_of_le' [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b ≤ c) : a ≤ c := by
  sorry

lemma lt_of_le_of_lt' [Preorder α] {a b c : α} (h₁ : a ≤ b) (h₂ : b < c) : a < c := by
  sorry

lemma lt_of_lt_of_ne [Preorder α] {a b c : α} (h₁ : a < b) (hne : b ≠ c) (h₂ : b ≤ c) : a < c := by
  sorry

lemma ne_of_lt_of_le [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b ≤ c) (h₃ : c ≤ a) : b ≠ c := by
  sorry

lemma lt_of_le_of_ne [PartialOrder α] {a b : α} (h₁ : a ≤ b) (h₂ : a ≠ b) : a < b := by
  sorry

lemma le_of_ne_of_lt [PartialOrder α] {a b : α} (h₁ : a ≠ b) (h₂ : a < b) : a ≤ b := by
  sorry

lemma lt_of_lt_of_eq' [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b = c) : a < c := by
  sorry

lemma lt_of_eq_of_lt' [Preorder α] {a b c : α} (h₁ : a = b) (h₂ : b < c) : a < c := by
  sorry

lemma inf_eq_left_of_le' [SemilatticeInf α] {a b : α} (h : a ≤ b) : a ⊓ b = a := by
  sorry

lemma inf_eq_right_of_le' [SemilatticeInf α] {a b : α} (h : b ≤ a) : a ⊓ b = b := by
  sorry

lemma sup_eq_left_of_le' [SemilatticeSup α] {a b : α} (h : b ≤ a) : a ⊔ b = a := by
  sorry

lemma sup_eq_right_of_le' [SemilatticeSup α] {a b : α} (h : a ≤ b) : a ⊔ b = b := by
  sorry

lemma bot_lt_iff_ne_bot [Preorder α] [OrderBot α] {a : α} : ⊥ < a ↔ a ≠ ⊥ := by
  sorry

lemma top_gt_iff_ne_top [Preorder α] [OrderTop α] {a : α} : a < ⊤ ↔ a ≠ ⊤ := by
  sorry

lemma max_eq_left_iff_le' [LinearOrder α] {a b : α} : max a b = a ↔ b ≤ a := by
  sorry

lemma max_eq_right_iff_le' [LinearOrder α] {a b : α} : max a b = b ↔ a ≤ b := by
  sorry

lemma min_eq_left_iff_le' [LinearOrder α] {a b : α} : min a b = a ↔ a ≤ b := by
  sorry

lemma min_eq_right_iff_le' [LinearOrder α] {a b : α} : min a b = b ↔ b ≤ a := by
  sorry

/-! ### Additive structures / `nsmul` / `zsmul` -/

lemma nsmul_injective [AddLeftCancelMonoid α] (n : ℕ) (hn : n ≠ 0) :
    Function.Injective (fun x : α => n • x) := by
  sorry

lemma nsmul_le_nsmul_iff_of_nonneg [CanonicallyOrderedAddMonoid α]
    {n : ℕ} (hn : 0 < n) {a b : α} :
    n • a ≤ n • b ↔ a ≤ b := by
  sorry

lemma nsmul_lt_nsmul_iff_of_pos [CanonicallyOrderedAddMonoid α]
    {n : ℕ} (hn : 0 < n) {a b : α} :
    n • a < n • b ↔ a < b := by
  sorry

lemma zsmul_le_zsmul_iff_of_pos [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : 0 < z) {a b : α} :
    z • a ≤ z • b ↔ a ≤ b := by
  sorry

lemma zsmul_lt_zsmul_iff_of_pos [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : 0 < z) {a b : α} :
    z • a < z • b ↔ a < b := by
  sorry

lemma zsmul_le_zsmul_iff_of_neg [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : z < 0) {a b : α} :
    z • a ≤ z • b ↔ b ≤ a := by
  sorry

lemma zsmul_lt_zsmul_iff_of_neg [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : z < 0) {a b : α} :
    z • a < z • b ↔ b < a := by
  sorry

lemma nsmul_sum [Semiring R] [AddCommMonoid α] [Module R α]
    (s : Finset ι) (n : ℕ) (f : ι → α) :
    n • s.sum f = s.sum (fun i => n • f i) := by
  sorry

lemma zsmul_sum [Ring R] [AddCommGroup α] [Module R α]
    (s : Finset ι) (z : ℤ) (f : ι → α) :
    z • s.sum f = s.sum (fun i => z • f i) := by
  sorry

/-! ### Function / composition / support -/

lemma comp_injective (f : β → γ) (g : α → β)
    (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (fun x => f (g x)) := by
  sorry

lemma comp_surjective (f : β → γ) (g : α → β)
    (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (fun x => f (g x)) := by
  sorry

lemma comp_bijective (f : β → γ) (g : α → β)
    (hf : Function.Bijective f) (hg : Function.Bijective g) :
    Function.Bijective (fun x => f (g x)) := by
  sorry

lemma support_subset_iff {α β} [Zero β] (f g : α → β) :
    (Function.support f ⊆ Function.support g) ↔
      ∀ x, g x = 0 → f x = 0 := by
  sorry

lemma support_comp_subset {α β γ} [Zero γ] (f : β → γ) (g : α → β) :
    Function.support (fun x => f (g x)) ⊆ g ⁻¹' Function.support f := by
  sorry

lemma support_sub_eq_union_support {α} [AddGroup α] (f g : ι → α) :
    Function.support (fun i => f i - g i) ⊆
      Function.support f ∪ Function.support g := by
  sorry

/-! ### Finset / Fintype -/

lemma Finset.card_subtype_eq_filter {s : Finset α} (p : α → Prop) [DecidablePred p] :
    Fintype.card {x // x ∈ s ∧ p x} = (s.filter p).card := by
  sorry

lemma Finset.card_product_eq_mul (s : Finset α) (t : Finset β) :
    (s.product t).card = s.card * t.card := by
  sorry

lemma Finset.card_sigma {s : Finset α} (t : α → Finset β) :
    (s.sigma t).card = s.sum (fun a => (t a).card) := by
  sorry

lemma Finset.card_biUnion (s : Finset α) (t : α → Finset β)
    (h : ∀ a₁ ∈ s, ∀ a₂ ∈ s, a₁ ≠ a₂ → Disjoint (t a₁) (t a₂)) :
    (s.biUnion t).card = s.sum (fun a => (t a).card) := by
  sorry

lemma Finset.sum_erase_add {β} [AddCommMonoid β]
    (s : Finset α) {a : α} (ha : a ∈ s) (f : α → β) :
    s.erase a |>.sum f + f a = s.sum f := by
  sorry

lemma Finset.sum_add_distrib' [AddCommMonoid β]
    (s : Finset α) (f g : α → β) :
    s.sum (fun x => f x + g x) = s.sum f + s.sum g := by
  sorry

lemma Finset.sum_image_eq_sum_preimage
    [DecidableEq β] [AddCommMonoid γ] (s : Finset α) (f : α → β) (g : β → γ) :
    (s.image f).sum g = s.sum (fun a => g (f a)) := by
  sorry

lemma Finset.subset_iff {s t : Finset α} :
    s ⊆ t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t := by
  sorry

lemma Finset.ssubset_iff_of_subset {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ s ⊆ t ∧ ∃ a ∈ t, a ∉ s := by
  sorry

lemma Finset.disjoint_left' {s t : Finset α} :
    Disjoint s t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t → False := by
  sorry

lemma Finset.disjoint_right' {s t : Finset α} :
    Disjoint s t ↔ ∀ ⦃a⦄, a ∈ t → a ∈ s → False := by
  sorry

/-! ### Multiset lemmas -/

lemma Multiset.subset_iff {s t : Multiset α} :
    s ≤ t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t := by
  sorry

lemma Multiset.eq_of_subset_of_card_le
    {s t : Multiset α} (h₁ : s ≤ t) (h₂ : t.card ≤ s.card) : s = t := by
  sorry

lemma Multiset.card_bind (s : Multiset α) (t : α → Multiset β) :
    (s.bind t).card = (s.map fun a => (t a).card).sum := by
  sorry

lemma Multiset.map_id' (s : Multiset α) :
    s.map id = s := by
  sorry

lemma Multiset.map_comp (f : β → γ) (g : α → β) (s : Multiset α) :
    s.map (fun x => f (g x)) = s.map g |>.map f := by
  sorry

lemma Multiset.card_sigma {s : Multiset α} (t : α → Multiset β) :
    (s.sigma t).card = (s.map fun a => (t a).card).sum := by
  sorry

lemma Multiset.sum_filter_add_sum_filter_not
    [AddCommMonoid β] (s : Multiset α) (p : α → Prop) [DecidablePred p] (f : α → β) :
    (s.filter p).map f |>.sum +
      (s.filter fun a => ¬ p a).map f |>.sum =
      s.map f |>.sum := by
  sorry

lemma Multiset.sum_add_distrib' [AddCommMonoid β]
    (s : Multiset α) (f g : α → β) :
    (s.map fun x => f x + g x).sum = (s.map f).sum + (s.map g).sum := by
  sorry

lemma Multiset.sum_image_eq_sum_erase_dups
    [AddCommMonoid β] (s : Multiset α) (f : α → β) :
    (s.eraseDups.map f).sum = (s.map f).sum := by
  sorry

/-! ### List lemmas -/

lemma List.Perm.comp_right {l₁ l₂ : List α} (h : l₁ ~ l₂) (f : α → β) :
    l₁.map f ~ l₂.map f := by
  sorry

lemma List.length_bind (l : List α) (f : α → List β) :
    (l.bind f).length = (l.map fun a => (f a).length).sum := by
  sorry

lemma List.map_injective_iff {f : α → β} :
    Function.Injective f ↔ ∀ ⦃l₁ l₂ : List α⦄, l₁.map f = l₂.map f → l₁ = l₂ := by
  sorry

lemma List.nodup_bind_of_nodup
    {l : List α} (f : α → List β)
    (h₁ : l.Nodup)
    (h₂ : ∀ a ∈ l, (f a).Nodup)
    (h₃ : ∀ ⦃a₁ a₂⦄, a₁ ≠ a₂ → Disjoint (f a₁) (f a₂)) :
    (l.bind f).Nodup := by
  sorry

lemma List.Perm.filter {l₁ l₂ : List α} (p : α → Bool)
    (h : l₁ ~ l₂) : l₁.filter p ~ l₂.filter p := by
  sorry

lemma List.Perm.length_eq {l₁ l₂ : List α} (h : l₁ ~ l₂) :
    l₁.length = l₂.length := by
  sorry

lemma List.ofFn_comp (f : Fin n → α) (g : α → β) :
    List.ofFn (fun i : Fin n => g (f i)) = (List.ofFn f).map g := by
  sorry

lemma List.ofFn_const (a : α) (n : ℕ) :
    List.ofFn (fun _ : Fin n => a) = List.replicate n a := by
  sorry

/-! ### Fin / VecNotation / matrix style lemmas -/

lemma Fin.cases_succ {n} (a : α) (f : Fin n → α) :
    (fun i : Fin (n+1) => if h : i.val = 0 then a else f ⟨i.val - 1, by
      have : i.val ≠ 0 := by
        sorry
      sorry⟩) = fun i => by
    sorry

lemma Fin.eq_of_veq {n} {i j : Fin n} (h : i.val = j.val) : i = j := by
  sorry

lemma Fin.forall_iff_univ {n} (p : Fin n → Prop) :
    (∀ i, p i) ↔ ∀ i ∈ (Finset.univ : Finset (Fin n)), p i := by
  sorry

lemma Finset.univ_sum_update
    {n} [DecidableEq (Fin n)] [AddCommMonoid β]
    (i : Fin n) (x : β) (f : Fin n → β) :
    (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
      = (Finset.univ.erase i).sum f + x := by
  sorry

lemma Fin.succ_above_castSucc {n} (i : Fin (n+1)) :
    Fin.succAbove (Fin.castSucc i) = Fin.castSucc (Fin.succAbove i) := by
  sorry

/-! ### Big operators and order interaction -/

lemma Finset.sum_le_sum_of_nonneg
    [OrderedCancelAddCommMonoid β]
    (s : Finset α) {f g : α → β}
    (hfg : ∀ x ∈ s, f x ≤ g x)
    (hgnn : ∀ x ∈ s, 0 ≤ g x) :
    s.sum f ≤ s.sum g := by
  sorry

lemma Multiset.sum_le_sum_of_nonneg'
    [OrderedCancelAddCommMonoid β]
    (s : Multiset α) {f g : α → β}
    (hfg : ∀ x ∈ s, f x ≤ g x)
    (hgnn : ∀ x ∈ s, 0 ≤ g x) :
    (s.map f).sum ≤ (s.map g).sum := by
  sorry

lemma Finset.sum_nonneg' [OrderedCancelAddCommMonoid β]
    (s : Finset α) (f : α → β) (h : ∀ x ∈ s, 0 ≤ f x) :
    0 ≤ s.sum f := by
  sorry

lemma Multiset.sum_nonneg' [OrderedCancelAddCommMonoid β]
    (s : Multiset α) (f : α → β) (h : ∀ x ∈ s, 0 ≤ f x) :
    0 ≤ (s.map f).sum := by
  sorry

lemma Finset.sum_eq_zero_of_nonneg_of_le
    [OrderedCancelAddCommMonoid β]
    (s : Finset α) (f : α → β)
    (hnn : ∀ x ∈ s, 0 ≤ f x)
    (hle : s.sum f ≤ 0) :
    s.sum f = 0 := by
  sorry

/-! ### Probability-like / averaging lemmas (without explicit prob structures) -/

lemma Finset.avg_le_iff
    [LinearOrderedField β] {s : Finset α} (hs : s.Nonempty) (f g : α → β)
    (h : ∀ x ∈ s, f x ≤ g x) :
    (s.sum f) / s.card ≤ (s.sum g) / s.card := by
  sorry

lemma Finset.avg_eq_iff
    [LinearOrderedField β] {s : Finset α} (hs : s.Nonempty) (f g : α → β)
    (hle : ∀ x ∈ s, f x ≤ g x)
    (heq : (s.sum f) / s.card = (s.sum g) / s.card) :
    ∀ x ∈ s, f x = g x := by
  sorry

/-! ### Set lemmas -/

lemma Set.subset_antisymm_iff {s t : Set α} :
    s ⊆ t ∧ t ⊆ s ↔ s = t := by
  sorry

lemma Set.subsingleton_of_subset_singleton {s : Set α} {a : α}
    (h : s ⊆ {a}) : s.Subsingleton := by
  sorry

lemma Set.injOn_of_injective (f : α → β) (s : Set α)
    (h : Function.Injective f) : Set.InjOn f s := by
  sorry

lemma Set.image_inter_subset (f : α → β) (s t : Set α) :
    f '' (s ∩ t) ⊆ f '' s ∩ f '' t := by
  sorry

lemma Set.preimage_subset_preimage_iff {f : α → β} {s t : Set β} :
    f ⁻¹' s ⊆ f ⁻¹' t ↔ s ∩ Set.range f ⊆ t := by
  sorry

lemma Set.subset_preimage_iff {f : α → β} {s : Set α} {t : Set β} :
    s ⊆ f ⁻¹' t ↔ f '' s ⊆ t := by
  sorry

/-! ### Fintype lemmas -/

lemma Fintype.card_sigma' (α : Type*) (β : α → Type*)
    [Fintype α] [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = Finset.univ.sum fun a : α => Fintype.card (β a) := by
  sorry

lemma Fintype.card_fun_eq_pow (α β : Type*)
    [Fintype α] [Fintype β] :
    Fintype.card (α → β) = (Fintype.card β) ^ (Fintype.card α) := by
  sorry

/-! ### Equiv lemmas -/

lemma Equiv.sum_comp_apply
    [AddCommMonoid β] (e : α ≃ α) (s : Finset α) (f : α → β) :
    s.sum (fun x => f (e x)) = (s.image e).sum f := by
  sorry

lemma Equiv.perm_sum_univ
    [AddCommMonoid β] [Fintype α] (e : α ≃ α) (f : α → β) :
    (Finset.univ : Finset α).sum (fun x => f (e x)) =
    (Finset.univ : Finset α).sum f := by
  sorry

/-! ### Matrix-like lemmas (on `Fin` indexed functions) -/

lemma sum_rows_eq_sum_cols
    [AddCommMonoid β] {m n : ℕ} (f : Fin m → Fin n → β) :
    (Finset.univ : Finset (Fin m)).sum
        (fun i => (Finset.univ : Finset (Fin n)).sum (fun j => f i j)) =
    (Finset.univ : Finset (Fin n)).sum
        (fun j => (Finset.univ : Finset (Fin m)).sum (fun i => f i j)) := by
  sorry

lemma Finset.sum_comp_fin
    [AddCommMonoid β] {n : ℕ} (f : Fin n → α) (g : α → β) :
    (Finset.univ : Finset (Fin n)).sum (fun i => g (f i)) =
    (Finset.univ : Finset (Fin n)).sum fun i => g (f i) := by
  -- nontriviality will come from intended use with rewriting
  sorry

/-! ### Extra lemmas related to VCSP-style definitions from the prompt -/

variable [AddCommMonoid C] [PartialOrder C] [IsOrderedAddMonoid C]

abbrev ValuedCSP (D C : Type*) [AddCommMonoid C] [PartialOrder C] [IsOrderedAddMonoid C] :=
  Set (Σ (n : ℕ), (Fin n → D) → C)

structure ValuedCSP.Term (Γ : ValuedCSP D C) (ι : Type*) where
  n : ℕ
  f : (Fin n → D) → C
  inΓ : ⟨n, f⟩ ∈ Γ
  app : Fin n → ι

def ValuedCSP.Term.evalSolution {Γ : ValuedCSP D C} {ι : Type*}
    (t : Γ.Term ι) (x : ι → D) : C :=
  t.f (x ∘ t.app)

abbrev ValuedCSP.Instance (Γ : ValuedCSP D C) (ι : Type*) : Type _ :=
  Multiset (Γ.Term ι)

def ValuedCSP.Instance.evalSolution {Γ : ValuedCSP D C} {ι : Type*}
    (I : Γ.Instance ι) (x : ι → D) : C :=
  (I.map (·.evalSolution x)).sum

lemma ValuedCSP.Instance.evalSolution_congr
    {Γ : ValuedCSP D C} {ι : Type*}
    (I : Γ.Instance ι) {x y : ι → D}
    (h : ∀ i, x i = y i) :
    I.evalSolution x = I.evalSolution y := by
  sorry

lemma ValuedCSP.Instance.evalSolution_add
    [OrderedCancelAddCommMonoid C]
    {Γ : ValuedCSP D C} {ι : Type*}
    (I J : Γ.Instance ι) (x : ι → D) :
    (I + J).evalSolution x = I.evalSolution x + J.evalSolution x := by
  sorry

lemma ValuedCSP.Term.evalSolution_invariant_under_renaming
    {Γ : ValuedCSP D C} {ι κ : Type*}
    (t : Γ.Term ι) (e : ι ≃ κ) (x : κ → D) :
    t.evalSolution (fun i => x (e i)) =
    (ValuedCSP.Term.evalSolution
      { n := t.n
        f := t.f
        inΓ := t.inΓ
        app := fun i => e (t.app i) } x) := by
  sorry

/-! ### FractionalOperation style lemmas (from the prompt) -/

abbrev FractionalOperation (D : Type*) (m : ℕ) : Type _ :=
  Multiset ((Fin m → D) → D)

variable {m : ℕ}

def FractionalOperation.size (ω : FractionalOperation D m) : ℕ := ω.card

def FractionalOperation.IsValid (ω : FractionalOperation D m) : Prop :=
  ω ≠ ∅

def FractionalOperation.tt {ι : Type*}
    (ω : FractionalOperation D m) (x : Fin m → ι → D) :
    Multiset (ι → D) :=
  ω.map (fun (g : (Fin m → D) → D) (i : ι) => g ((Function.swap x) i))

lemma FractionalOperation.size_pos_of_valid {ω : FractionalOperation D m}
    (h : ω.IsValid) : 0 < ω.size := by
  sorry

lemma FractionalOperation.exists_ne_of_two_le_card
    {ω : FractionalOperation D m} (hcard : 2 ≤ ω.size) :
    ∃ g₁ g₂, g₁ ∈ ω ∧ g₂ ∈ ω ∧ g₁ ≠ g₂ := by
  sorry

lemma FractionalOperation.tt_map_const {ι : Type*}
    (ω : FractionalOperation D m) (x : Fin m → ι → D) (c : D) :
    FractionalOperation.tt ω (fun i _ => c) =
      ω.map (fun g _ => g (fun _ => c)) := by
  sorry

lemma FractionalOperation.tt_congr {ι : Type*}
    {ω : FractionalOperation D m} {x y : Fin m → ι → D}
    (h : ∀ i j, x i j = y i j) :
    FractionalOperation.tt ω x = FractionalOperation.tt ω y := by
  sorry

/-! ### Symmetry style lemma reminiscent of fractional polymorphisms -/

lemma List.Perm.of_ofFn_perm {n : ℕ} {x y : Fin n → D}
    (h : List.ofFn x ~ List.ofFn y) :
    List.Perm (List.ofFn x) (List.ofFn y) := by
  exact h

lemma List.Perm.comp_ofFn {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n → D) :
    List.Perm (List.ofFn x) (List.ofFn fun i => x (σ i)) := by
  sorry

lemma FractionalOperation.IsSymmetric_of_perm
    {ω : FractionalOperation D m}
    (h : ∀ x y : Fin m → D,
      (∃ σ : Equiv.Perm (Fin m), y = fun i => x (σ i)) →
        ∀ g ∈ ω, g x = g y) :
    ∀ x y : Fin m → D,
      List.Perm (List.ofFn x) (List.ofFn y) → ∀ g ∈ ω, g x = g y := by
  sorry