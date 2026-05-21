import Mathlib

lemma disjSum_singleton_left {α β} (a : α) (t : Finset β) :
    ({a} : Finset α).disjSum t = insert (.inl a) (t.map .inr) := by
  sorry

lemma disjSum_singleton_right {α β} (s : Finset α) (b : β) :
    s.disjSum ({b} : Finset β) = insert (.inr b) (s.map .inl) := by
  sorry

lemma disjSum_cons_left {α β} (a : α) (s : Finset α) (t : Finset β) (h : a ∉ s) :
    (Finset.cons a s h).disjSum t =
      Finset.cons (.inl a) (s.disjSum t)
        (by
          have := ?_; exact this) := by
  sorry

lemma disjSum_cons_right {α β} (b : β) (s : Finset α) (t : Finset β) (h : b ∉ t) :
    s.disjSum (Finset.cons b t h) =
      Finset.cons (.inr b) (s.disjSum t)
        (by
          have := ?_; exact this) := by
  sorry

lemma disjSum_union_left {α β} [DecidableEq α] (s₁ s₂ : Finset α) (t : Finset β) :
    (s₁ ∪ s₂).disjSum t = (s₁.disjSum t) ∪ (s₂.disjSum t) := by
  sorry

lemma disjSum_union_right {α β} [DecidableEq β] (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∪ t₂) = (s.disjSum t₁) ∪ (s.disjSum t₂) := by
  sorry

lemma disjSum_inter_left {α β} [DecidableEq α] (s₁ s₂ : Finset α) (t : Finset β) :
    (s₁ ∩ s₂).disjSum t = (s₁.disjSum t) ∩ (s₂.disjSum t) := by
  sorry

lemma disjSum_inter_right {α β} [DecidableEq β] (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∩ t₂) = (s.disjSum t₁) ∩ (s.disjSum t₂) := by
  sorry

lemma disjSum_sdiff_left {α β} [DecidableEq α] (s₁ s₂ : Finset α) (t : Finset β) :
    (s₁ \ s₂).disjSum t = (s₁.disjSum t) \ (s₂.disjSum t) := by
  sorry

lemma disjSum_sdiff_right {α β} [DecidableEq β] (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ \ t₂) = (s.disjSum t₁) \ (s.disjSum t₂) := by
  sorry

lemma disjSum_subset_iff_left {α β} {s₁ s₂ : Finset α} {t : Finset β} :
    s₁.disjSum t ⊆ s₂.disjSum t ↔ s₁ ⊆ s₂ := by
  sorry

lemma disjSum_subset_iff_right {α β} {s : Finset α} {t₁ t₂ : Finset β} :
    s.disjSum t₁ ⊆ s.disjSum t₂ ↔ t₁ ⊆ t₂ := by
  sorry

lemma disjSum_ssubset_iff_left {α β} {s₁ s₂ : Finset α} {t : Finset β} :
    s₁.disjSum t ⊂ s₂.disjSum t ↔ s₁ ⊂ s₂ := by
  sorry

lemma disjSum_ssubset_iff_right {α β} {s : Finset α} {t₁ t₂ : Finset β} :
    s.disjSum t₁ ⊂ s.disjSum t₂ ↔ t₁ ⊂ t₂ := by
  sorry

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β) :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  sorry

lemma disjSum_filter_right {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β) :
    s.disjSum (t.filter q) = (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by
  sorry

lemma disjSum_image_inl {α β} [DecidableEq (α ⊕ β)] (s : Finset α) (t : Finset β) :
    (s.image Sum.inl) ∪ (t.image Sum.inr) = s.disjSum t := by
  sorry

lemma disjSum_image_inr {α β} [DecidableEq (α ⊕ β)] (s : Finset α) (t : Finset β) :
    s.disjSum t = (s.image Sum.inl) ∪ (t.image Sum.inr) := by
  sorry

lemma disjSum_biUnion_left {α β γ} [DecidableEq (α ⊕ β)]
    (f : γ → Finset α) (s : Finset γ) (t : Finset β) :
    (s.biUnion fun i => (f i).disjSum t) =
      (s.biUnion fun i => (f i).map .inl) ∪ t.map .inr := by
  sorry

lemma disjSum_biUnion_right {α β γ} [DecidableEq (α ⊕ β)]
    (g : γ → Finset β) (s : Finset α) (t : Finset γ) :
    (t.biUnion fun i => s.disjSum (g i)) =
      s.map .inl ∪ (t.biUnion fun i => (g i).map .inr) := by
  sorry

lemma disjSum_erase_left {α β} [DecidableEq α]
    (s : Finset α) (t : Finset β) (a : α) :
    (s.erase a).disjSum t = (s.disjSum t).erase (.inl a) := by
  sorry

lemma disjSum_erase_right {α β} [DecidableEq β]
    (s : Finset α) (t : Finset β) (b : β) :
    s.disjSum (t.erase b) = (s.disjSum t).erase (.inr b) := by
  sorry

lemma disjSum_eq_left {α β} (s : Finset α) (t : Finset β) :
    s.disjSum t = s.map .inl ↔ t = ∅ := by
  sorry

lemma disjSum_eq_right {α β} (s : Finset α) (t : Finset β) :
    s.disjSum t = t.map .inr ↔ s = ∅ := by
  sorry

lemma disjSum_nonempty_iff {α β} {s : Finset α} {t : Finset β} :
    (s.disjSum t).Nonempty ↔ s.Nonempty ∨ t.Nonempty := by
  sorry

lemma disjSum_eq_singleton_iff {α β} {s : Finset α} {t : Finset β} {x : α ⊕ β} :
    s.disjSum t = {x} ↔
      (∃ a, x = .inl a ∧ s = {a} ∧ t = ∅) ∨
      ∃ b, x = .inr b ∧ s = ∅ ∧ t = {b} := by
  sorry

lemma disjSum_filter_map_left {α β γ}
    (f : α → Option γ) (s : Finset α) (t : Finset β)
    (h : ∀ x y, f x = some y → f x = f x → x = x) :
    (s.filterMap f h).disjSum t =
      (s.disjSum t).filterMap (Sum.elim f fun _ => none) (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma disjSum_filter_map_right {α β γ}
    (g : β → Option γ) (s : Finset α) (t : Finset β)
    (h : ∀ x y, g x = some y → g x = g x → x = x) :
    s.disjSum (t.filterMap g h) =
      (s.disjSum t).filterMap (Sum.elim (fun _ => none) g) (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma disjSum_image_eq_disjUnion {α β γ}
    (s : Finset α) (t : Finset β) (f : α ⊕ β → γ)
    (hf : Function.Injective f) :
    (s.disjSum t).image f =
      (s.image (f ∘ Sum.inl)).disjUnion (t.image (f ∘ Sum.inr))
        (by
          have := ?_ ; exact this) := by
  sorry

lemma disjSum_card_le {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).card ≤ s.card + t.card := by
  sorry

lemma toLeft_subset {α β} {u v : Finset (α ⊕ β)} :
    u ⊆ v → u.toLeft ⊆ v.toLeft := by
  sorry

lemma toRight_subset {α β} {u v : Finset (α ⊕ β)} :
    u ⊆ v → u.toRight ⊆ v.toRight := by
  sorry

lemma toLeft_eq_empty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toLeft = (∅ : Finset α) ↔ ∀ a, Sum.inl a ∉ u := by
  sorry

lemma toRight_eq_empty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toRight = (∅ : Finset β) ↔ ∀ b, Sum.inr b ∉ u := by
  sorry

lemma toLeft_nonempty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toLeft.Nonempty ↔ ∃ a, Sum.inl a ∈ u := by
  sorry

lemma toRight_nonempty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toRight.Nonempty ↔ ∃ b, Sum.inr b ∈ u := by
  sorry

lemma toLeft_image_inl {α β} [DecidableEq α] (s : Finset α) :
    (s.image Sum.inl : Finset (α ⊕ β)).toLeft = s := by
  sorry

lemma toRight_image_inr {α β} [DecidableEq β] (t : Finset β) :
    (t.image Sum.inr : Finset (α ⊕ β)).toRight = t := by
  sorry

lemma toLeft_image_inr {α β} [DecidableEq (α ⊕ β)] (t : Finset β) :
    (t.image Sum.inr : Finset (α ⊕ β)).toLeft = ∅ := by
  sorry

lemma toRight_image_inl {α β} [DecidableEq (α ⊕ β)] (s : Finset α) :
    (s.image Sum.inl : Finset (α ⊕ β)).toRight = ∅ := by
  sorry

lemma toLeft_disjoint_toRight {α β} (u : Finset (α ⊕ β)) :
    Disjoint (u.toLeft.map .inl) (u.toRight.map .inr) := by
  sorry

lemma toLeft_subset_of_forall {α β} {u : Finset (α ⊕ β)} {s : Finset α}
    (h : ∀ a, Sum.inl a ∈ u → a ∈ s) :
    u.toLeft ⊆ s := by
  sorry

lemma toRight_subset_of_forall {α β} {u : Finset (α ⊕ β)} {t : Finset β}
    (h : ∀ b, Sum.inr b ∈ u → b ∈ t) :
    u.toRight ⊆ t := by
  sorry

lemma toLeft_filter_inl {α β} (u : Finset (α ⊕ β)) :
    u.filter (fun x => match x with | .inl _ => True | .inr _ => False) =
      u.toLeft.map .inl := by
  sorry

lemma toRight_filter_inr {α β} (u : Finset (α ⊕ β)) :
    u.filter (fun x => match x with | .inl _ => False | .inr _ => True) =
      u.toRight.map .inr := by
  sorry

lemma card_toLeft_lt_card {α β} {u : Finset (α ⊕ β)} :
    u.toLeft.card < u.card → u.toRight.Nonempty := by
  sorry

lemma card_toRight_lt_card {α β} {u : Finset (α ⊕ β)} :
    u.toRight.card < u.card → u.toLeft.Nonempty := by
  sorry

lemma toLeft_bind {α β γ} (u : Finset (α ⊕ β)) (f : α → Finset γ) :
    u.toLeft.bind f = u.bind (fun x => match x with | .inl a => f a | .inr _ => ∅) := by
  sorry

lemma toRight_bind {α β γ} (u : Finset (α ⊕ β)) (g : β → Finset γ) :
    u.toRight.bind g = u.bind (fun x => match x with | .inl _ => ∅ | .inr b => g b) := by
  sorry

lemma toLeft_attach {α β} (u : Finset (α ⊕ β)) :
    u.toLeft.attach = u.attach.filterMap
      (fun x =>
        match x.1 with
        | .inl a => some ⟨a, by
            have := ?_ ; exact this⟩
        | .inr _ => none)
      (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma toRight_attach {α β} (u : Finset (α ⊕ β)) :
    u.toRight.attach = u.attach.filterMap
      (fun x =>
        match x.1 with
        | .inl _ => none
        | .inr b => some ⟨b, by
            have := ?_ ; exact this⟩)
      (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma toLeft_eq_toLeft_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toLeft = v.toLeft ↔ ∀ a, .inl a ∈ u ↔ .inl a ∈ v := by
  sorry

lemma toRight_eq_toRight_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toRight = v.toRight ↔ ∀ b, .inr b ∈ u ↔ .inr b ∈ v := by
  sorry

lemma toLeft_injective_iff {α β} :
    Function.Injective (@Finset.toLeft α β) ↔ (IsEmpty β) := by
  sorry

lemma toRight_injective_iff {α β} :
    Function.Injective (@Finset.toRight α β) ↔ (IsEmpty α) := by
  sorry

lemma sumEquiv_apply_toLeft {α β} (u : Finset (α ⊕ β)) :
    (Finset.sumEquiv (α := α) (β := β) u).1 = u.toLeft := by
  sorry

lemma sumEquiv_apply_toRight {α β} (u : Finset (α ⊕ β)) :
    (Finset.sumEquiv (α := α) (β := β) u).2 = u.toRight := by
  sorry

lemma sumEquiv_mono {α β} :
    Monotone (Finset.sumEquiv (α := α) (β := β)) := by
  sorry

lemma sumEquiv_symm_mono {α β} :
    Monotone (Finset.sumEquiv (α := α) (β := β)).symm := by
  sorry

lemma sumEquiv_image_swap {α β} (u : Finset (α ⊕ β)) :
    Finset.sumEquiv (α := α) (β := β) (u.image Sum.swap) =
      Prod.swap (Finset.sumEquiv (α := β) (β := α) u) := by
  sorry

lemma sumEquiv_map_emb {α β γ δ}
    (f : α ↪ γ) (g : β ↪ δ) (u : Finset (α ⊕ β)) :
    (u.map (Sum.map f g).toEmbedding).sumEquiv =
      (u.sumEquiv).map f g := by
  sorry

lemma map_toLeft_inl {α β} (u : Finset (α ⊕ β)) :
    u.toLeft.map (.inl : α ↪ α ⊕ β) ⊆ u := by
  sorry

lemma map_toRight_inr {α β} (u : Finset (α ⊕ β)) :
    u.toRight.map (.inr : β ↪ α ⊕ β) ⊆ u := by
  sorry

lemma disjoint_toLeft_toRight {α β} (u : Finset (α ⊕ β)) :
    Disjoint (u.toLeft.map .inl) (u.toRight.map .inr) := by
  sorry

lemma disjSum_image_sumComm {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Equiv.sumComm _ _).toEmbedding =
      t.disjSum s := by
  sorry

lemma disjSum_image_sumCongr {α α' β β'}
    (e₁ : α ≃ α') (e₂ : β ≃ β')
    (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Sum.map e₁ e₂).toEmbedding =
      (s.map e₁.toEmbedding).disjSum (t.map e₂.toEmbedding) := by
  sorry

lemma disjSum_filter_left_eq {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β) :
    (s.filter p).disjSum t =
      (s.disjSum t).filter fun x => match x with | .inl a => p a | .inr _ => True := by
  sorry

lemma disjSum_filter_right_eq {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β) :
    s.disjSum (t.filter q) =
      (s.disjSum t).filter fun x => match x with | .inl _ => True | .inr b => q b := by
  sorry

lemma disjSum_attach_left {α β} (s : Finset α) (t : Finset β) :
    (s.attach.disjSum t) =
      (s.disjSum t).attach.filterMap
        (fun x =>
          match x.1 with
          | .inl a => some ⟨a, by
              have := ?_ ; exact this⟩
          | .inr _ => none)
        (by
          intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma disjSum_attach_right {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t.attach) =
      (s.disjSum t).attach.filterMap
        (fun x =>
          match x.1 with
          | .inl _ => none
          | .inr b => some ⟨b, by
              have := ?_ ; exact this⟩)
        (by
          intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry

lemma disjSum_product_left {α β γ} (s : Finset α) (t : Finset β) (u : Finset γ) :
    (s.product u).disjSum t =
      (s.disjSum t).product u := by
  sorry

lemma disjSum_product_right {α β γ} (s : Finset α) (t : Finset β) (u : Finset γ) :
    s.disjSum (t.product u) =
      (s.disjSum t).product u := by
  sorry

lemma toLeft_product {α β γ} (u : Finset (α ⊕ β)) (v : Finset γ) :
    (u.product v).toLeft = u.toLeft.product v := by
  sorry

lemma toRight_product {α β γ} (u : Finset (α ⊕ β)) (v : Finset γ) :
    (u.product v).toRight = u.toRight.product v := by
  sorry

lemma toLeft_biUnion {α β γ} [DecidableEq γ]
    (s : Finset γ) (f : γ → Finset (α ⊕ β)) :
    (s.biUnion f).toLeft = s.biUnion fun i => (f i).toLeft := by
  sorry

lemma toRight_biUnion {α β γ} [DecidableEq γ]
    (s : Finset γ) (f : γ → Finset (α ⊕ β)) :
    (s.biUnion f).toRight = s.biUnion fun i => (f i).toRight := by
  sorry

lemma toLeft_fold_add {α β} [DecidableEq (α ⊕ β)]
    [AddCommMonoid α] (u : Finset (α ⊕ β)) :
    (u.toLeft).sum (fun a => a) =
      u.sum (fun x => match x with | .inl a => a | .inr _ => 0) := by
  sorry

lemma toRight_fold_add {α β} [DecidableEq (α ⊕ β)]
    [AddCommMonoid β] (u : Finset (α ⊕ β)) :
    (u.toRight).sum (fun b => b) =
      u.sum (fun x => match x with | .inl _ => 0 | .inr b => b) := by
  sorry

lemma disjSum_sum_image_inl_inr {α β} [DecidableEq (α ⊕ β)]
    (s : Finset α) (t : Finset β) :
    s.disjSum t = (s.image Sum.inl ∪ t.image Sum.inr) := by
  sorry

lemma disjSum_fold_add {α β γ}
    [Std.Commutative (fun x y : γ => x + y)]
    [Std.Associative (fun x y : γ => x + y)]
    [Zero γ]
    (s : Finset α) (t : Finset β) (f : α → γ) (g : β → γ) :
    (s.disjSum t).fold (fun x y => x + y) 0
      (fun x => match x with | .inl a => f a | .inr b => g b) =
      s.fold (fun x y => x + y) 0 f +
      t.fold (fun x y => x + y) 0 g := by
  sorry

lemma disjSum_attach_sum {α β}
    [AddCommMonoid α] [AddCommMonoid β]
    (s : Finset α) (t : Finset β) :
    (s.disjSum t).card =
      s.card + t.card := by
  sorry

lemma toLeft_image_sumComm_eq_toRight {α β}
    [DecidableEq (α ⊕ β)] (u : Finset (α ⊕ β)) :
    (u.image (Equiv.sumComm _ _)).toLeft = u.toRight := by
  sorry

lemma toRight_image_sumComm_eq_toLeft {α β}
    [DecidableEq (α ⊕ β)] (u : Finset (α ⊕ β)) :
    (u.image (Equiv.sumComm _ _)).toRight = u.toLeft := by
  sorry

lemma disjSum_finsetRange_left {β}
    (n : ℕ) (t : Finset β) :
    (Finset.range n).disjSum t =
      ((Finset.range n).map .inl) ∪ t.map .inr := by
  sorry

lemma disjSum_finsetRange_right {α}
    (s : Finset α) (n : ℕ) :
    s.disjSum (Finset.range n) =
      s.map .inl ∪ (Finset.range n).map .inr := by
  sorry

lemma toLeft_range_inl {α} :
    (Finset.range 0 : Finset (α ⊕ PUnit)).toLeft = (∅ : Finset α) := by
  sorry

lemma toRight_range_inr {β} :
    (Finset.range 0 : Finset (PUnit ⊕ β)).toRight = (∅ : Finset β) := by
  sorry

lemma disjSum_univ_left {α β} [Fintype α] (t : Finset β) :
    (Finset.univ : Finset α).disjSum t =
      (Finset.univ.map .inl) ∪ t.map .inr := by
  sorry

lemma disjSum_univ_right {α β} [Fintype β] (s : Finset α) :
    s.disjSum (Finset.univ : Finset β) =
      s.map .inl ∪ (Finset.univ.map .inr) := by
  sorry
