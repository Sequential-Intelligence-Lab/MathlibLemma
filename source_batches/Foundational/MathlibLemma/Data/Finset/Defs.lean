import Mathlib

lemma Finset.eq_of_subset_of_subset {α} {s t : Finset α} (h₁ : s ⊆ t) (h₂ : t ⊆ s) : s = t := by
  sorry

lemma Finset.subset_antisymm {α} {s t : Finset α} : s ⊆ t → t ⊆ s → s = t := by
  sorry

lemma Finset.subset_of_ssubset {α} {s t : Finset α} (h : s ⊂ t) : s ⊆ t := by
  sorry

lemma Finset.not_ssubset_self {α} (s : Finset α) : ¬ s ⊂ s := by
  sorry

lemma Finset.ssubset_irrefl {α} (s : Finset α) : ¬ s ⊂ s := by
  sorry

lemma Finset.ssubset_mk_iff {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ ∃ a ∈ t, a ∉ s := by
  sorry

lemma Finset.eq_of_subset_of_card_le {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : t.card ≤ s.card) : s = t := by
  sorry

lemma Finset.subset_iff_ssubset_or_eq {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  sorry

lemma Finset.ssubset_iff_subset_card {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ s.card < t.card := by
  sorry

lemma Finset.ssubset_iff_card_lt {α} [DecidableEq α] {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ s.card < t.card := by
  sorry

lemma Finset.ssubset_of_subset_of_card_lt {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : s.card < t.card) : s ⊂ t := by
  sorry

lemma Finset.subset_of_ssubset_or_eq {α} {s t : Finset α}
    (h : s ⊂ t ∨ s = t) : s ⊆ t := by
  sorry

lemma Finset.ssubset_of_subset_of_ne {α} {s t : Finset α} (h₁ : s ⊆ t) (h₂ : s ≠ t) :
    s ⊂ t := by
  sorry

lemma Finset.ssubset_iff_exists_insert {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ ∃ a ∈ t, s ∪ {a} = t := by
  sorry

lemma Finset.exists_mem_not_subset {α} {s t : Finset α} (h : ¬ s ⊆ t) :
    ∃ a ∈ s, a ∉ t := by
  sorry

lemma Finset.subset_iff {α} {s t : Finset α} :
    s ⊆ t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t := by
  sorry

lemma Finset.ssubset_iff {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ ∃ a ∈ t, a ∉ s := by
  sorry

lemma Finset.subset_univ {α} (s : Finset α) [Fintype α] : s ⊆ (Finset.univ : Finset α) := by
  sorry

lemma Finset.subset_univ_setLike {α} (s : Finset α) :
    (s : Set α) ⊆ (Set.univ : Set α) := by
  sorry

lemma Finset.univ_subset_iff {α} [Fintype α] (s : Finset α) :
    (Finset.univ : Finset α) ⊆ s ↔ ∀ a : α, a ∈ s := by
  sorry

lemma Finset.eq_univ_iff_forall {α} [Fintype α] (s : Finset α) :
    s = (Finset.univ : Finset α) ↔ ∀ a : α, a ∈ s := by
  sorry

lemma Finset.subset_of_eq_of_subset {α} {s t u : Finset α}
    (h : s = t) (h' : t ⊆ u) : s ⊆ u := by
  sorry

lemma Finset.subset_of_subset_of_eq {α} {s t u : Finset α}
    (h : s ⊆ t) (h' : t = u) : s ⊆ u := by
  sorry

lemma Finset.ssubset_trans_left {α} {s t u : Finset α}
    (h₁ : s ⊂ t) (h₂ : t ⊆ u) : s ⊂ u := by
  sorry

lemma Finset.ssubset_trans_right {α} {s t u : Finset α}
    (h₁ : s ⊆ t) (h₂ : t ⊂ u) : s ⊂ u := by
  sorry

lemma Finset.ssubset_iff_exists_subset {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ ∃ u, s ⊆ u ∧ u ⊆ t ∧ s ≠ u := by
  sorry

lemma Finset.ssubset_of_subset_of_not_subset {α} {s t u : Finset α}
    (h₁ : s ⊆ t) (h₂ : ¬ t ⊆ u) (h₃ : u ⊆ t) : u ⊂ t := by
  sorry

lemma Finset.subset_of_forall {α} {s t : Finset α}
    (h : ∀ a, a ∈ s → a ∈ t) : s ⊆ t := by
  sorry

lemma Finset.ssubset_of_subset_of_exists_not_mem {α} {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : ∃ a ∈ t, a ∉ s) : s ⊂ t := by
  sorry

lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  sorry

lemma Finset.empty_subset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊆ s := by
  sorry

lemma Finset.eq_empty_of_subset_empty {α} {s : Finset α}
    (h : s ⊆ (∅ : Finset α)) : s = ∅ := by
  sorry

lemma Finset.subset_of_ssubset_of_not_subset {α} {s t u : Finset α}
    (h₁ : s ⊂ t) (h₂ : ¬ s ⊆ u) (h₃ : t ⊆ u) : False := by
  sorry

lemma Finset.subset_of_forall_mem {α} {s t : Finset α}
    (h : ∀ ⦃a⦄, a ∈ s → a ∈ t) : s ⊆ t := by
  sorry

lemma Finset.subset_of_eq_of_subset' {α} {s t u : Finset α}
    (h : (s : Set α) = t) (h' : t ⊆ (u : Set α)) : s ⊆ u := by
  sorry

lemma Finset.subset_iff_subset_coe {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  sorry

lemma Finset.ssubset_iff_ssubset_coe {α} {s t : Finset α} :
    s ⊂ t ↔ (s : Set α) ⊂ (t : Set α) := by
  sorry

lemma Finset.subset_of_subset_coe {α} {s t : Finset α}
    (h : (s : Set α) ⊆ (t : Set α)) : s ⊆ t := by
  sorry

lemma Finset.ssubset_of_ssubset_coe {α} {s t : Finset α}
    (h : (s : Set α) ⊂ (t : Set α)) : s ⊂ t := by
  sorry

lemma Finset.mem_of_subset_coe {α} {s t : Finset α} {a : α}
    (h : (s : Set α) ⊆ (t : Set α)) (ha : a ∈ s) : a ∈ t := by
  sorry

lemma Finset.ssubset_ne {α} {s t : Finset α} (h : s ⊂ t) : s ≠ t := by
  sorry

lemma Finset.ssubset_iff_ne_and_subset {α} {s t : Finset α} :
    s ⊂ t ↔ s ≠ t ∧ s ⊆ t := by
  sorry

lemma Finset.ssubset_iff_subset_and_ne {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ t ≠ s := by
  sorry

lemma Finset.exists_mem_of_ssubset {α} {s t : Finset α}
    (h : s ⊂ t) : ∃ a, a ∈ t ∧ a ∉ s := by
  sorry

lemma Finset.subset_insert_iff {α} [DecidableEq α] {a : α} {s t : Finset α} :
    s ⊆ insert a t ↔ (s ⊆ t ∧ a ∈ s → a ∈ t) := by
  sorry

lemma Finset.subset_singleton_iff {α} [DecidableEq α] {a : α} {s : Finset α} :
    s ⊆ {a} ↔ (∀ b ∈ s, b = a) := by
  sorry

lemma Finset.subset_image_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ ∀ a ∈ s, f a ∈ t := by
  sorry

lemma Finset.image_subset_iff {α β} [DecidableEq α]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ ∀ a ∈ s, f a ∈ t := by
  sorry

lemma Finset.preimage_subset_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset β} {t : Finset α} :
    t ⊆ s.preimage f (by intro; simp) ↔ ∀ a ∈ t, f a ∈ s := by
  sorry

lemma Finset.forall_mem_subtype_iff {α} (s : Finset α) (p : s → Prop) :
    (∀ x : s, p x) ↔ ∀ a ∈ s, p ⟨a, by assumption⟩ := by
  sorry

lemma Finset.exists_mem_subtype_iff {α} (s : Finset α) (p : s → Prop) :
    (∃ x : s, p x) ↔ ∃ a ∈ s, p ⟨a, by assumption⟩ := by
  sorry

lemma Finset.subtype_equiv_coe {α} (s : Finset α) :
    (s : Set α) ≃ s := by
  sorry

lemma Finset.forall_coe_iff {α} (s : Finset α) (p : α → Prop) :
    (∀ x : s, p x) ↔ ∀ a ∈ s, p a := by
  sorry

lemma Finset.exists_coe_iff {α} (s : Finset α) (p : α → Prop) :
    (∃ x : s, p x) ↔ ∃ a ∈ s, p a := by
  sorry

lemma Finset.subset_coe_iff {α} {s t : Finset α} :
    (s : Set α) ⊆ (t : Set α) ↔ s ⊆ t := by
  sorry

lemma Finset.ssubset_coe_iff {α} {s t : Finset α} :
    (s : Set α) ⊂ (t : Set α) ↔ s ⊂ t := by
  sorry

lemma Finset.subset_of_injective_image {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    {s t : Finset α} (h : s.image f ⊆ t.image f) : s ⊆ t := by
  sorry

lemma Finset.ssubset_of_injective_image {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    {s t : Finset α} (h : s.image f ⊂ t.image f) : s ⊂ t := by
  sorry

lemma Finset.eq_of_subset_of_injOn {α} {s t : Finset α} {f : α → α}
    (hsub : s ⊆ t) (hsub' : t ⊆ s) (hinj : Set.InjOn f (s : Set α)) :
    s = t := by
  sorry

lemma Finset.subset_image_subtype_val {α} (s : Finset α) :
    s ⊆ (s : Set α).toFinset := by
  sorry

lemma Finset.coe_ssubset_univ_iff {α} [Fintype α] {s : Finset α} :
    (s : Set α) ⊂ (Set.univ : Set α) ↔ s ⊂ (Finset.univ : Finset α) := by
  sorry

lemma Finset.ssubset_univ_iff {α} [Fintype α] {s : Finset α} :
    s ⊂ (Finset.univ : Finset α) ↔ ∃ a : α, a ∉ s := by
  sorry

lemma Finset.subset_univ_iff {α} [Fintype α] (s : Finset α) :
    s ⊆ (Finset.univ : Finset α) := by
  sorry

lemma Finset.mem_of_ssubset_of_mem {α} {s t : Finset α} {a : α}
    (h : s ⊂ t) (ha : a ∈ s) : a ∈ t := by
  sorry

lemma Finset.ssubset_trans {α} {s t u : Finset α}
    (h₁ : s ⊂ t) (h₂ : t ⊂ u) : s ⊂ u := by
  sorry

lemma Finset.ssubset_of_subset_of_ssubset' {α} {s t u : Finset α}
    (h₁ : s ⊆ t) (h₂ : t ⊂ u) : s ⊂ u := by
  sorry

lemma Finset.ssubset_of_ssubset_of_subset' {α} {s t u : Finset α}
    (h₁ : s ⊂ t) (h₂ : t ⊆ u) : s ⊂ u := by
  sorry

lemma Finset.ssubset_of_subset_of_not_subset' {α} {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : ¬ t ⊆ s) : s ⊂ t := by
  sorry

lemma Finset.ssubset_iff_exists_insert_subset {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ ∃ a ∈ t, s ⊆ t.erase a := by
  sorry

lemma Finset.subset_iff_forall_mem {α} {s t : Finset α} :
    s ⊆ t ↔ ∀ {a}, a ∈ s → a ∈ t := by
  sorry

lemma Finset.subset_of_subset_of_subset {α} {s t u v : Finset α}
    (h₁ : s ⊆ t) (h₂ : t ⊆ u) (h₃ : u ⊆ v) : s ⊆ v := by
  sorry

lemma Finset.subset_iff_subset_val {α} {s t : Finset α} :
    s ⊆ t ↔ s.val ⊆ t.val := by
  sorry

lemma Finset.ssubset_iff_lt_val {α} {s t : Finset α} :
    s ⊂ t ↔ s.val < t.val := by
  sorry

lemma Finset.subset_iff_coe_subset {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  sorry

lemma Finset.mem_of_ssubset_right {α} {s t : Finset α} {a : α}
    (h : s ⊂ t) (ha : a ∈ s) : a ∈ t := by
  sorry

lemma Finset.mem_of_ssubset_left {α} {s t : Finset α} {a : α}
    (h : s ⊂ t) (ha : a ∈ t) (hnot : a ∉ s → False) : a ∈ s := by
  sorry

lemma Finset.ssubset_empty_iff {α} {s : Finset α} :
    s ⊂ (∅ : Finset α) ↔ False := by
  sorry

lemma Finset.empty_ssubset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊂ s ↔ s ≠ ∅ := by
  sorry

lemma Finset.ssubset_of_subset_of_card_ne {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : s.card ≠ t.card) : s ⊂ t := by
  sorry

lemma Finset.forall_subset_iff {α} {s t : Finset α} :
    (∀ a ∈ s, a ∈ t) ↔ s ⊆ t := by
  sorry

lemma Finset.exists_not_mem_of_not_subset {α} {s t : Finset α}
    (h : ¬ s ⊆ t) : ∃ a, a ∈ s ∧ a ∉ t := by
  sorry

lemma Finset.not_subset_iff_exists {α} {s t : Finset α} :
    ¬ s ⊆ t ↔ ∃ a, a ∈ s ∧ a ∉ t := by
  sorry

lemma Finset.ssubset_of_subset_ne {α} {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : s ≠ t) : s ⊂ t := by
  sorry

lemma Finset.ssubset_iff_subset_not_subset {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ ¬ t ⊆ s := by
  sorry

lemma Finset.subset_iff_ssubset_or_eq' {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  sorry

lemma Finset.ssubset_iff_subset_ne' {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ s ≠ t := by
  sorry

lemma Finset.subset_antisymm_iff' {α} {s t : Finset α} :
    s = t ↔ s ⊆ t ∧ t ⊆ s := by
  sorry

lemma Finset.ssubset_of_subset_of_not_forall {α} {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : ¬ ∀ a ∈ t, a ∈ s) : s ⊂ t := by
  sorry

lemma Finset.ssubset_iff_exists_not_mem {α} {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ ∃ a ∈ t, a ∉ s := by
  sorry

lemma Finset.image_subset_iff_subset_preimage {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ s ⊆ t.preimage f (by intro; simp) := by
  sorry

lemma Finset.preimage_mono {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s t : Finset β} (h : s ⊆ t) :
    s.preimage f (by intro; simp) ⊆ t.preimage f (by intro; simp) := by
  sorry

lemma Finset.image_mono {α β} [DecidableEq α]
    {f : α → β} {s t : Finset α} (h : s ⊆ t) :
    s.image f ⊆ t.image f := by
  sorry

lemma Finset.ssubset_of_image_ssubset {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    {s t : Finset α} (h : s.image f ⊂ t.image f) : s ⊂ t := by
  sorry

lemma Finset.subset_of_image_subset {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    {s t : Finset α} (h : s.image f ⊆ t.image f) : s ⊆ t := by
  sorry

lemma Finset.ssubset_of_subset_union_right {α} [DecidableEq α] {s t : Finset α}
    (h : s ⊆ s ∪ t) (hne : t ≠ ∅) : s ⊂ s ∪ t := by
  sorry

lemma Finset.ssubset_of_subset_union_left {α} [DecidableEq α] {s t : Finset α}
    (h : t ⊆ s ∪ t) (hne : s ≠ ∅) : t ⊂ s ∪ t := by
  sorry
