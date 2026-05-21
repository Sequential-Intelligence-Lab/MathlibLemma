import Mathlib

theorem Finset.max_eq_coe_max' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.max = (s.max' hs : WithBot α) := by
  sorry

theorem Finset.min_eq_coe_min' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.min = (s.min' hs : WithTop α) := by
  sorry

theorem Finset.max'_eq_max'_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (h_subset : (s : Set α) = t) :
    s.max' hs = t.max' ht := by
  sorry

theorem Finset.min'_eq_min'_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (h_subset : (s : Set α) = t) :
    s.min' hs = t.min' ht := by
  sorry

theorem Finset.max'_subset_antisymm {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (hst : s ⊆ t) (hts : t ⊆ s) :
    s.max' hs = t.max' ht := by
  sorry

theorem Finset.min'_subset_antisymm {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (hst : s ⊆ t) (hts : t ⊆ s) :
    s.min' hs = t.min' ht := by
  sorry

theorem Finset.max'_strictMono_on {α} [LinearOrder α] :
    StrictMonoOn (fun (s : Finset α) ↦ (if h : s.Nonempty then s.max' h else (Classical.choice ‹Nonempty α›)))
      {s : Finset α | s.Nonempty} := by
  sorry

theorem Finset.min'_strictAnti_on {α} [LinearOrder α] :
    StrictAntiOn (fun (s : Finset α) ↦ (if h : s.Nonempty then s.min' h else (Classical.choice ‹Nonempty α›)))
      {s : Finset α | s.Nonempty} := by
  sorry

theorem Finset.max'_map_embedding {α β} [LinearOrder α] [LinearOrder β]
    (e : α ↪ β) {s : Finset α} (hs : s.Nonempty) :
    (s.image e).max' (hs.image _) = e (s.max' hs) := by
  sorry

theorem Finset.min'_map_embedding {α β} [LinearOrder α] [LinearOrder β]
    (e : α ↪ β) {s : Finset α} (hs : s.Nonempty) :
    (s.image e).min' (hs.image _) = e (s.min' hs) := by
  sorry

theorem Finset.max'_filter_le {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ x ≤ a).Nonempty) :
    s.filter (fun x ↦ x ≤ a) |>.max' hs ≤ a := by
  sorry

theorem Finset.min'_filter_ge {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ a ≤ x).Nonempty) :
    a ≤ s.filter (fun x ↦ a ≤ x) |>.min' hs := by
  sorry

theorem Finset.max'_filter_lt {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ x < a).Nonempty) :
    s.filter (fun x ↦ x < a) |>.max' hs < a := by
  sorry

theorem Finset.min'_filter_gt {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ a < x).Nonempty) :
    a < s.filter (fun x ↦ a < x) |>.min' hs := by
  sorry

theorem Finset.max_mem_iff {α} [LinearOrder α] {s : Finset α} {a : WithBot α} :
    a ∈ s.image (fun x : α ↦ (x : WithBot α)) ∧
      (∀ b ∈ s.image (fun x : α ↦ (x : WithBot α)), b ≤ a) ↔ a = s.max := by
  sorry

theorem Finset.min_mem_iff {α} [LinearOrder α] {s : Finset α} {a : WithTop α} :
    a ∈ s.image (fun x : α ↦ (x : WithTop α)) ∧
      (∀ b ∈ s.image (fun x : α ↦ (x : WithTop α)), a ≤ b) ↔ a = s.min := by
  sorry

theorem Finset.max'_unique {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) {a : α}
    (ha : a ∈ s) (hmax : ∀ b ∈ s, b ≤ a) :
    s.max' hs = a := by
  sorry

theorem Finset.min'_unique {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) {a : α}
    (ha : a ∈ s) (hmin : ∀ b ∈ s, a ≤ b) :
    s.min' hs = a := by
  sorry

theorem Finset.max'_eq_of_mem {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hle : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    s.max' hs = a ↔ s.max' hs = b := by
  sorry

theorem Finset.min'_eq_of_mem {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hle : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    s.min' hs = a ↔ s.min' hs = b := by
  sorry

theorem Finset.max'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    a = b := by
  sorry

theorem Finset.min'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    a = b := by
  sorry

theorem Finset.max'_eq_iff_mem_and_le {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) {a : α} :
    s.max' hs = a ↔ a ∈ s ∧ ∀ b ∈ s, b ≤ a := by
  sorry

theorem Finset.min'_eq_iff_mem_and_le {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) {a : α} :
    s.min' hs = a ↔ a ∈ s ∧ ∀ b ∈ s, a ≤ b := by
  sorry

theorem Finset.max'_eq_max'_image_id {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.max' hs = (s.image id).max' (hs.image _) := by
  sorry

theorem Finset.min'_eq_min'_image_id {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.min' hs = (s.image id).min' (hs.image _) := by
  sorry

theorem Finset.max'_image_eq_of_injective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Injective f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).max' (hs.image _) = f (s.max' hs) := by
  sorry

theorem Finset.min'_image_eq_of_injective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Injective f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).min' (hs.image _) = f (s.min' hs) := by
  sorry

theorem Finset.max_image_le_iff {α β} [LinearOrder α] {f : β → α} (s : Finset β)
    {a : α} :
    (∃ x ∈ s, ∀ y ∈ s, f y ≤ f x) ∧ (∀ x ∈ s, f x ≤ a) ↔
      ∀ x ∈ s, f x ≤ a := by
  sorry

theorem Finset.min_image_ge_iff {α β} [LinearOrder α] {f : β → α} (s : Finset β)
    {a : α} :
    (∃ x ∈ s, ∀ y ∈ s, f x ≤ f y) ∧ (∀ x ∈ s, a ≤ f x) ↔
      ∀ x ∈ s, a ≤ f x := by
  sorry

theorem Finset.max'_union_eq_left_of_subset {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hsub : t ⊆ s)
    (hmax : s.max' hs ∉ t) :
    (s ∪ t).max' (hs.mono (by intro x hx; exact Or.inl hx)) = s.max' hs := by
  sorry

theorem Finset.min'_union_eq_right_of_subset {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hsub : s ⊆ t)
    (hmin : t.min' ht ∉ s) :
    (s ∪ t).min' (ht.mono (by intro x hx; exact Or.inr hx)) = t.min' ht := by
  sorry

theorem Finset.max'_insert_of_le {α} [LinearOrder α] {a : α} {s : Finset α}
    (hs : s.Nonempty) (h : ∀ x ∈ s, x ≤ a) :
    (insert a s).max' (s.insert_nonempty a) = a := by
  sorry

theorem Finset.min'_insert_of_ge {α} [LinearOrder α] {a : α} {s : Finset α}
    (hs : s.Nonempty) (h : ∀ x ∈ s, a ≤ x) :
    (insert a s).min' (s.insert_nonempty a) = a := by
  sorry

theorem Finset.max'_eq_max'_erase_insert {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) (a : α) (ha : a ∈ s) :
    s.max' hs = (insert a (s.erase a)).max' (by
      have : (s.erase a).Nonempty := by
        sorry
      exact (this.mono (by intro x hx; exact Or.inr (mem_of_mem_erase hx))) ) := by
  sorry

theorem Finset.min'_eq_min'_erase_insert {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) (a : α) (ha : a ∈ s) :
    s.min' hs = (insert a (s.erase a)).min' (by
      have : (s.erase a).Nonempty := by
        sorry
      exact (this.mono (by intro x hx; exact Or.inr (mem_of_mem_erase hx))) ) := by
  sorry

theorem Finset.max'_subset_of_forall_le {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty)
    (hle : ∀ x ∈ s, ∀ y ∈ t, y ≤ x) :
    t.max' ht ≤ s.min' hs := by
  sorry

theorem Finset.min'_subset_of_forall_ge {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty)
    (hle : ∀ x ∈ s, ∀ y ∈ t, x ≤ y) :
    s.max' hs ≤ t.min' ht := by
  sorry

theorem Finset.max_le_max_of_subset {α} [LinearOrder α] {s t : Finset α} :
    s ⊆ t → s.max ≤ t.max := by
  sorry

theorem Finset.min_ge_min_of_subset {α} [LinearOrder α] {s t : Finset α} :
    s ⊆ t → t.min ≤ s.min := by
  sorry

theorem Finset.max_lt_iff {α} [LinearOrder α] {s : Finset α} {a : WithBot α} :
    s.max < a ↔ ∀ x ∈ s, (x : WithBot α) < a := by
  sorry

theorem Finset.lt_min_iff {α} [LinearOrder α] {s : Finset α} {a : WithTop α} :
    a < s.min ↔ ∀ x ∈ s, (a : WithTop α) < x := by
  sorry

theorem Finset.max'_image_comp {α β γ} [LinearOrder β] [LinearOrder γ]
    {f : α → β} {g : β → γ} (hf : Monotone f) (hg : Monotone g)
    (s : Finset α) (hs : s.Nonempty) :
    (s.image (g ∘ f)).max' (hs.image _) =
      g ((s.image f).max' (hs.image _)) := by
  sorry

theorem Finset.min'_image_comp {α β γ} [LinearOrder β] [LinearOrder γ]
    {f : α → β} {g : β → γ} (hf : Monotone f) (hg : Monotone g)
    (s : Finset α) (hs : s.Nonempty) :
    (s.image (g ∘ f)).min' (hs.image _) =
      g ((s.image f).min' (hs.image _)) := by
  sorry

theorem Finset.max'_image_antitone {α β} [LinearOrder β] {f : α → β}
    (hf : Antitone f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).max' (hs.image _) = f (s.min' hs) := by
  sorry

theorem Finset.min'_image_antitone {α β} [LinearOrder β] {f : α → β}
    (hf : Antitone f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).min' (hs.image _) = f (s.max' hs) := by
  sorry

theorem Finset.max'_map_ofDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ofDual (s.image toDual |>.max' (hs.image _)) = s.min' hs := by
  sorry

theorem Finset.min'_map_ofDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ofDual (s.image toDual |>.min' (hs.image _)) = s.max' hs := by
  sorry

theorem Finset.max'_map_toDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    toDual (s.image ofDual |>.max' (hs.image _)) = s.min' hs := by
  sorry

theorem Finset.min'_map_toDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    toDual (s.image ofDual |>.min' (hs.image _)) = s.max' hs := by
  sorry

theorem Finset.card_filter_lt_max'_succ {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) :
    (s.filter fun x ↦ x < s.max' hs).card + 1 = s.card := by
  sorry

theorem Finset.card_filter_gt_min'_succ {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) :
    (s.filter fun x ↦ s.min' hs < x).card + 1 = s.card := by
  sorry

theorem Finset.exists_between_min'_max' {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) :
    ∀ x, s.min' hs < x → x < s.max' hs → ∃ y ∈ s, x ≤ y ∧ y ≤ s.max' hs := by
  sorry

theorem Finset.exists_between_min'_max'_strict {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) :
    ∀ x, s.min' hs < x → x < s.max' hs → ∃ y ∈ s, x < y ∧ y ≤ s.max' hs := by
  sorry

theorem Finset.max'_mem_filter_ge {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) :
    s.max' hs ∈ s.filter (fun x ↦ s.min' hs ≤ x) := by
  sorry

theorem Finset.min'_mem_filter_le {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) :
    s.min' hs ∈ s.filter (fun x ↦ x ≤ s.max' hs) := by
  sorry

theorem Finset.max'_eq_max'_image_subtype {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    s.max' hs = ⟨(s.image Subtype.val).max' (hs.image _),
      by
        have : (s.image Subtype.val).Nonempty := hs.image _
        sorry⟩ := by
  sorry

theorem Finset.min'_eq_min'_image_subtype {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    s.min' hs = ⟨(s.image Subtype.val).min' (hs.image _),
      by
        have : (s.image Subtype.val).Nonempty := hs.image _
        sorry⟩ := by
  sorry

theorem Finset.max'_image_subtype_val {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    (s.image Subtype.val).max' (hs.image _) = s.max' hs := by
  sorry

theorem Finset.min'_image_subtype_val {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    (s.image Subtype.val).min' (hs.image _) = s.min' hs := by
  sorry

theorem Finset.max'_coe_nat {s : Finset ℕ} (hs : s.Nonempty) :
    (s.max' hs : WithBot ℕ) = s.max := by
  sorry

theorem Finset.min'_coe_nat {s : Finset ℕ} (hs : s.Nonempty) :
    (s.min' hs : WithTop ℕ) = s.min := by
  sorry

theorem Finset.max'_succ_le_of_forall {s : Finset ℕ} (hs : s.Nonempty) {k : ℕ}
    (h : ∀ n ∈ s, n ≤ k) :
    s.max' hs ≤ k := by
  sorry

theorem Finset.min'_ge_of_forall {s : Finset ℕ} (hs : s.Nonempty) {k : ℕ}
    (h : ∀ n ∈ s, k ≤ n) :
    k ≤ s.min' hs := by
  sorry

theorem Finset.exists_mem_eq_min' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ∃ a ∈ s, a = s.min' hs := by
  sorry

theorem Finset.exists_mem_eq_max' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ∃ a ∈ s, a = s.max' hs := by
  sorry

theorem Finset.max'_eq_iff_forall_le {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) {a : α} :
    s.max' hs = a ↔ a ∈ s ∧ ∀ b ∈ s, b ≤ a := by
  sorry

theorem Finset.min'_eq_iff_forall_ge {α} [LinearOrder α] {s : Finset α}
    (hs : s.Nonempty) {a : α} :
    s.min' hs = a ↔ a ∈ s ∧ ∀ b ∈ s, a ≤ b := by
  sorry

theorem Finset.max'_mem_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (hst : s ⊆ t) :
    s.max' hs ∈ t := by
  sorry

theorem Finset.min'_mem_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (hst : s ⊆ t) :
    s.min' hs ∈ t := by
  sorry

theorem Finset.max'_image_eq_of_surjective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Surjective f) (s : Finset β) (hs : s.Nonempty)
    (himg : s ⊆ (Finset.univ.image f)) :
    ∃ t : Finset α, (t.image f).max' (by
      have : t.Nonempty := by sorry
      exact this.image _) = s.max' hs := by
  sorry

theorem Finset.min'_image_eq_of_surjective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Surjective f) (s : Finset β) (hs : s.Nonempty)
    (himg : s ⊆ (Finset.univ.image f)) :
    ∃ t : Finset α, (t.image f).min' (by
      have : t.Nonempty := by sorry
      exact this.image _) = s.min' hs := by
  sorry

theorem Finset.max'_subset_iff {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) :
    s.max' hs ≤ t.max' ht ↔ ∀ a ∈ s, ∃ b ∈ t, a ≤ b := by
  sorry

theorem Finset.min'_subset_iff {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) :
    t.min' ht ≤ s.min' hs ↔ ∀ a ∈ s, ∃ b ∈ t, b ≤ a := by
  sorry

theorem Finset.max'_disjoint_union {α} [LinearOrder α] [DecidableEq α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hdis : Disjoint s t) :
    (s ∪ t).max' (hs.mono (by intro x hx; exact Or.inl hx)) =
      max (s.max' hs) (t.max' ht) := by
  sorry

theorem Finset.min'_disjoint_union {α} [LinearOrder α] [DecidableEq α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hdis : Disjoint s t) :
    (s ∪ t).min' (hs.mono (by intro x hx; exact Or.inl hx)) =
      min (s.min' hs) (t.min' ht) := by
  sorry

theorem Finset.max'_image_le_iff {α β} [LinearOrder β] {f : α → β}
    (hf : Monotone f) (s : Finset α) (hs : s.Nonempty) {b : β} :
    (s.image f).max' (hs.image _) ≤ b ↔ ∀ a ∈ s, f a ≤ b := by
  sorry

theorem Finset.min'_image_ge_iff {α β} [LinearOrder β] {f : α → β}
    (hf : Monotone f) (s : Finset α) (hs : s.Nonempty) {b : β} :
    b ≤ (s.image f).min' (hs.image _) ↔ ∀ a ∈ s, b ≤ f a := by
  sorry

theorem Finset.max'_subset_image {α β} [LinearOrder β] {f : α → β}
    (s : Finset α) (hs : s.Nonempty) :
    s.max' hs ∈ s.image id := by
  sorry

theorem Finset.min'_subset_image {α β} [LinearOrder β] {f : α → β}
    (s : Finset α) (hs : s.Nonempty) :
    s.min' hs ∈ s.image id := by
  sorry
