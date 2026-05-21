import Mathlib

lemma Fintype.card_fin (n : ℕ) : Fintype.card (Fin n) = n := by
  sorry

lemma Fin.eq_of_veq {n : ℕ} {i j : Fin n} (h : (i : ℕ) = j) : i = j := by
  sorry

lemma Fin.eq_iff_veq {n : ℕ} (i j : Fin n) : i = j ↔ (i : ℕ) = j := by
  sorry

lemma Finset.univ_fin_eq_filter_lt (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      ((Finset.range n).attach).map ⟨fun i => ⟨i, by
        have := (Fin.isLt i); exact this⟩, by
        intro x y h; cases x; cases y; cases h; simp⟩ := by
  sorry

lemma Fin.subtype_fintype (n : ℕ) (p : Fin n → Prop) [DecidablePred p] :
    Fintype {i : Fin n // p i} := by
  classical
  refine Fintype.ofFinite ?_; infer_instance

lemma Fin.fintype_le (n m : ℕ) (h : n ≤ m) : Fintype (Fin n → Fin m) := by
  classical
  refine Fintype.ofFinite ?_; infer_instance

lemma Fin.cast_mk {n : ℕ} {i : ℕ} (h : i < n) :
    Fin.castLT (f := fun k => k) ⟨i, h⟩ (by simpa) = ⟨i, h⟩ := by
  sorry

lemma Fin.succAbove_bij {n : ℕ} (i : Fin (n+1)) :
    Function.Bijective (i.succAbove) := by
  sorry

lemma Fin.succAbove_involutive_iff {n : ℕ} (i j : Fin (n+1)) :
    i.succAbove j = j ↔ j ≠ i := by
  sorry

lemma Finset.univ_fin_succ (n : ℕ) :
    (Finset.univ : Finset (Fin (n+1))) =
      Finset.insert 0 ((Finset.univ : Finset (Fin n)).map ⟨Fin.succ, Fin.succ_injective _⟩) := by
  sorry

lemma Finset.univ_fin_eq_bind_singleton (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).bind (fun k => {⟨k, Nat.lt_of_lt_of_le ?h ?h'⟩}) := by
  sorry

lemma Finset.univ_fin_image_val (n : ℕ) :
    (Finset.univ : Finset (Fin n)).image (fun i : Fin n => (i : ℕ)) = Finset.range n := by
  sorry

lemma Finset.mem_univ_fin {n : ℕ} (i : Fin n) :
    i ∈ (Finset.univ : Finset (Fin n)) := by
  simp

lemma Finset.card_univ_fin (n : ℕ) :
    (Finset.univ : Finset (Fin n)).card = n := by
  sorry

lemma Finset.univ_fin_product_univ_fin (m n : ℕ) :
    (Finset.univ : Finset (Fin m × Fin n)) =
      (Finset.univ : Finset (Fin m)).product (Finset.univ : Finset (Fin n)) := by
  sorry

lemma Finset.univ_fin_sigma_univ (n : ℕ) :
    (Finset.univ : Finset (Sigma fun _ : Fin n => Fin n)) =
      (Finset.univ : Finset (Fin n)).bind
        (fun i => (Finset.univ : Finset (Fin n)).map
          ⟨fun j => ⟨i, j⟩, by intro x y h; cases x; cases y; cases h; rfl⟩) := by
  sorry

lemma Fintype.card_unique {α : Type*} [Unique α] [Fintype α] :
    Fintype.card α = 1 := by
  sorry

lemma Fintype.card_subtype_eq {α : Type*} [Fintype α] (s : Set α) [DecidablePred s] :
    Fintype.card {x // s x} = (Finset.univ.filter (fun a : α => s a)).card := by
  sorry

lemma Fintype.card_subtype_eq_filter {α : Type*} [Fintype α] (p : α → Prop) [DecidablePred p] :
    Fintype.card {x // p x} =
      (Finset.univ.filter fun a : α => p a).card := by
  sorry

lemma Fintype.card_psigma_prop_left {α : Prop} {β : α → Type*}
    [Decidable α] [∀ a, Fintype (β a)] :
    Fintype.card (Sigma' β) =
      if h : α then Fintype.card (β h) else 0 := by
  sorry

lemma Fintype.card_psigma_prop_right {α : Type*} {β : α → Prop}
    [∀ a, Decidable (β a)] [Fintype α] :
    Fintype.card (Sigma' β) =
      Fintype.card {a : α // β a} := by
  sorry

lemma Fintype.card_psigma_prop_prop {α : Prop} {β : α → Prop}
    [Decidable α] [∀ a, Decidable (β a)] :
    Fintype.card (Sigma' β) ≤ 1 := by
  sorry

lemma Fintype.card_pfun_prop (p : Prop) [Decidable p] (α : p → Type*) [∀ hp, Fintype (α hp)] :
    Fintype.card (∀ hp : p, α hp) =
      if h : p then Fintype.card (α h) else 1 := by
  sorry

lemma Fintype.card_ulift (α : Type*) [Fintype α] :
    Fintype.card (ULift α) = Fintype.card α := by
  sorry

lemma Fintype.card_plift (α : Type*) [Fintype α] :
    Fintype.card (PLift α) = Fintype.card α := by
  sorry

lemma Fintype.card_quotient_eq [Fintype α] (s : Setoid α)
    [DecidableRel (fun x y : α => x ≈ y)] :
    Fintype.card (Quotient s) ≤ Fintype.card α := by
  sorry

lemma Fintype.card_quotient_le_of_surjective [Fintype α] [Fintype β]
    (f : α → β) (h : Function.Surjective f) :
    Fintype.card (Quot β) ≤ Fintype.card α := by
  sorry

lemma Fintype.card_prod_left {α β} [Fintype (α × β)] [Nonempty β] [DecidableEq α] :
    Fintype.card α ≤ Fintype.card (α × β) := by
  sorry

lemma Fintype.card_prod_right {α β} [Fintype (α × β)] [Nonempty α] [DecidableEq β] :
    Fintype.card β ≤ Fintype.card (α × β) := by
  sorry

lemma Finite.fintype_subtype {α : Type*} [Finite α] (p : α → Prop) [DecidablePred p] :
    Fintype {x // p x} := by
  classical
  exact (nonempty_fintype {x // p x}).some

lemma Finite.fintype_sigma {α : Type*} [Finite α] (β : α → Type*)
    [∀ a, Finite (β a)] : Fintype (Sigma β) := by
  classical
  refine Fintype.ofFinite _

lemma Finite.fintype_pi {ι : Type*} [Finite ι] (α : ι → Type*)
    [∀ i, Fintype (α i)] : Fintype (∀ i, α i) := by
  classical
  refine Fintype.ofFinite _

lemma Fintype.card_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    Fintype.card (∀ i, α i) = ∏ i, Fintype.card (α i) := by
  sorry

lemma Fintype.card_fun_fin {n : ℕ} (β : Type*) [Fintype β] :
    Fintype.card (Fin n → β) = (Fintype.card β)^n := by
  sorry

lemma Fintype.card_fun {α β : Type*} [Fintype α] [Fintype β] :
    Fintype.card (α → β) = (Fintype.card β)^(Fintype.card α) := by
  sorry

lemma Finset.univ_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    (Finset.univ : Finset (∀ i, α i)) =
      (Finset.univ : Finset (Fin n)).pi fun i => (Finset.univ : Finset (α i)) := by
  sorry

lemma Fintype.card_subtype_eq_univ_filter {α : Type*} [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    Fintype.card {x // p x} =
      (Finset.univ.filter fun x => p x).card := by
  sorry

lemma Fintype.card_subtype_le (α : Type*) [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    Fintype.card {x // p x} ≤ Fintype.card α := by
  sorry

lemma Finset.subset_univ_of_fintype (s : Finset α) [Fintype α] :
    s ⊆ Finset.univ := by
  simp

lemma Finset.image_univ_eq_range (f : ℕ → ℕ) (n : ℕ)
    (hf : ∀ i < n, f i < n) (hinj : Set.InjOn f {i | i < n}) :
    (Finset.univ : Finset (Fin n)).image (fun i : Fin n => Fin.mk (f i) (hf i i.2)) =
      Finset.univ := by
  sorry

lemma List.ofFn_eq_univ_val {n : ℕ} (f : Fin n → α) :
    List.ofFn f = (Finset.univ.val.map f) := by
  sorry

lemma List.length_finRange (n : ℕ) :
    (List.finRange n).length = n := by
  sorry

lemma List.mem_finRange_iff {n : ℕ} {k : ℕ} :
    k ∈ List.finRange n ↔ k < n := by
  sorry

lemma List.finRange_nodup (n : ℕ) :
    (List.finRange n).Nodup := by
  simpa using List.nodup_finRange n

lemma List.ofFn_fin_eq (n : ℕ) :
    List.ofFn (fun i : Fin n => (i : ℕ)) = List.finRange n := by
  sorry

lemma Finset.univ_image_val_fin {n : ℕ} :
    (Finset.univ : Finset (Fin n)).image (fun i : Fin n => (i : ℕ)) =
      Finset.range n := by
  sorry

lemma Finset.map_univ_injective {α β : Type*} [Fintype α] [DecidableEq β]
    (f : α ↪ β) :
    (Finset.univ.map f).card = Fintype.card α := by
  sorry

lemma Finset.univ_filter_true {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => True) = Finset.univ := by
  sorry

lemma Finset.univ_filter_false {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => False) = ∅ := by
  sorry

lemma Finset.univ_filter_subtype {α : Type*} [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    (Finset.univ.filter fun x : α => p x) =
      Fintype.elems {x // p x}.map ⟨Subtype.val, by
        intro x y h; cases x; cases y; cases h; rfl⟩ := by
  sorry

lemma Fintype.card_eq_card_univ (α : Type*) [Fintype α] :
    Fintype.card α = (Finset.univ : Finset α).card := by
  sorry

lemma Fintype.eq_of_subsingleton_card {α : Type*} [Fintype α]
    (h : Fintype.card α = 1) :
    ∀ x y : α, x = y := by
  sorry

lemma Fintype.card_sigma {α : Type*} [Fintype α] (β : α → Type*)
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = ∑ a, Fintype.card (β a) := by
  sorry

lemma Fintype.card_sum {α β : Type*} [Fintype α] [Fintype β] :
    Fintype.card (Sum α β) = Fintype.card α + Fintype.card β := by
  sorry

lemma Fintype.card_psigma {α : Type*} (β : α → Type*) [Fintype α]
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma' β) = ∑ a, Fintype.card (β a) := by
  sorry

lemma Fintype.card_multiset (s : Multiset α) [DecidableEq α] :
    Fintype.card {x // x ∈ s} = s.toFinset.card := by
  sorry

lemma Multiset.count_univ_eq_card [DecidableEq α] [Fintype α] :
    (Finset.univ.val.count = fun a : α => 1) := by
  funext a; simpa using Multiset.count_univ (a := a)

lemma Multiset.map_univ_val_injective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Injective f) :
    Multiset.map f (Finset.univ : Finset α).val =
      (Finset.univ : Finset α).val.map f := by
  sorry

lemma Multiset.map_univ_val_surjective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Surjective f) :
    (Finset.univ : Finset β).val ⊆
      Multiset.map f (Finset.univ : Finset α).val := by
  sorry

lemma Multiset.map_univ_val_bijective {α β} [Fintype α] [Fintype β]
    (f : α → β) :
    Function.Bijective f ↔
      Multiset.map f (Finset.univ : Finset α).val =
        (Finset.univ : Finset β).val := by
  sorry

lemma Finite.exists_minimal_wrt {α : Type*} [Finite α]
    (r : α → α → Prop) (P : α → Prop)
    (hP : ∃ x, P x) (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (hwell : ∀ x, ¬r x x) :
    ∃ x, P x ∧ ∀ y, P y → r y x → False := by
  classical
  sorry

lemma Multiset.univ_eq_coe (α : Type*) [Fintype α] :
    (Finset.univ : Finset α).val = (Multiset.universe α) := by
  sorry

lemma Finite.exists_injective_to_fin {α : Type*} [Finite α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  classical
  obtain ⟨n, e⟩ := Finite.exists_equiv_fin α
  refine ⟨n, ?_, trivial⟩
  refine (Equiv.toEmbedding e).trans ?_

lemma Fintype.equivFin_of_card {α : Type*} [Fintype α] {n : ℕ}
    (h : Fintype.card α = n) : α ≃ Fin n := by
  classical
  sorry

lemma Finite.exists_eq_card_fintype (α : Type*) [Finite α] :
    ∃ n, Fintype.card α = n := by
  classical
  obtain ⟨n, e⟩ := Finite.exists_equiv_fin α
  refine ⟨n, ?_⟩
  simpa using Fintype.card_congr e

lemma Fintype.card_eq_of_equiv {α β : Type*} [Fintype α] [Fintype β]
    (e : α ≃ β) :
    Fintype.card α = Fintype.card β := by
  simpa using Fintype.card_congr e

lemma Fintype.card_le_of_injective {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Injective f) :
    Fintype.card α ≤ Fintype.card β := by
  classical
  sorry

lemma Fintype.card_surjective_le {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Surjective f) :
    Fintype.card β ≤ Fintype.card α := by
  classical
  sorry

lemma Fintype.card_eq_iff_bijective {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β) :
    Fintype.card α = Fintype.card β ↔ Function.Bijective f := by
  classical
  sorry

lemma Fintype.exists_bijective_iff_card_eq {α β : Type*} [Fintype α] [Fintype β] :
    (∃ f : α → β, Function.Bijective f) ↔ Fintype.card α = Fintype.card β := by
  classical
  sorry

lemma Fintype.card_bool_eq_two : Fintype.card Bool = 2 := by
  simp

lemma Fintype.card_unit_eq_one : Fintype.card Unit = 1 := by
  simp

lemma Fintype.card_punit_eq_one : Fintype.card PUnit = 1 := by
  simp

lemma Fintype.card_empty_eq_zero : Fintype.card Empty = 0 := by
  simp

lemma Finite.trunc_of_exists {α : Type*} [Finite α] (P : α → Prop)
    [DecidablePred P] (h : ∃ a, P a) :
    Trunc {a // P a} := by
  classical
  have := truncSigmaOfExists (α := α) (P := P) h
  refine this.bind ?_
  intro x
  refine Trunc.mk ⟨x.1, x.2⟩

lemma trunc_of_nonempty_fintype_eq_some {α : Type*} [Nonempty α] [Fintype α] :
    ∃ a : α, truncOfNonemptyFintype α = Trunc.mk a := by
  classical
  sorry

lemma truncSigmaOfExists_mk {α : Type*} [Fintype α] (P : α → Prop)
    [DecidablePred P] (h : ∃ a, P a) :
    ∃ a, Trunc.map Sigma.fst (truncSigmaOfExists (α := α) (P := P) h) = Trunc.mk a := by
  classical
  sorry

lemma exists_seq_of_forall_finset_exists_monotone {α : Type*}
    (P : α → Prop) (r : α → α → Prop)
    (h : ∀ s : Finset α, (∀ x ∈ s, P x) → ∃ y, P y ∧ ∀ x ∈ s, r x y) :
    ∃ f : ℕ → α, (∀ n, P (f n)) ∧ ∀ m n, m ≤ n → r (f m) (f n) := by
  classical
  sorry

lemma exists_seq_of_forall_finset_exists_pairwise'
    {α : Type*} (P : α → Prop) (r : α → α → Prop)
    [IsSymm α r]
    (h : ∀ s : Finset α, (∀ x ∈ s, P x) → ∃ y, P y ∧ ∀ x ∈ s, r x y) :
    ∃ f : ℕ → α, Pairwise (r on f) := by
  classical
  obtain ⟨f, _, hf⟩ := exists_seq_of_forall_finset_exists' P r h
  exact ⟨f, hf⟩

lemma Finset.univ_sigma_univ {α : Type*} [Fintype α]
    (β : α → Type*) [∀ a, Fintype (β a)] :
    (Finset.univ : Finset (Sigma β)) =
      (Finset.univ : Finset α).bind
        (fun a => (Finset.univ : Finset (β a)).map
          ⟨fun b => ⟨a, b⟩, by intro x y h; cases x; cases y; cases h; rfl⟩) := by
  sorry

lemma Finset.card_univ_sigma {α : Type*} [Fintype α]
    (β : α → Type*) [∀ a, Fintype (β a)] :
    (Finset.univ : Finset (Sigma β)).card =
      ∑ a, (Finset.univ : Finset (β a)).card := by
  sorry

lemma Finset.card_univ_pi {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  sorry

lemma Finset.univ_product_univ {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α × β)) =
      (Finset.univ : Finset α).product (Finset.univ : Finset β) := by
  sorry

lemma Finset.card_univ_product {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α × β)).card =
      (Finset.univ : Finset α).card * (Finset.univ : Finset β).card := by
  sorry

lemma Finset.univ_sum_univ {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α ⊕ β)) =
      ((Finset.univ.image Sum.inl) ∪ (Finset.univ.image Sum.inr)) := by
  sorry

lemma Finset.card_univ_sum {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α ⊕ β)).card =
      (Finset.univ : Finset α).card + (Finset.univ : Finset β).card := by
  sorry

lemma Finset.subset_univ_iff {α : Type*} [Fintype α] (s : Finset α) :
    s ⊆ Finset.univ ↔ True := by
  simp

lemma Finset.eq_univ_iff_forall {α : Type*} [Fintype α] (s : Finset α) :
    s = Finset.univ ↔ ∀ x, x ∈ s := by
  classical
  constructor
  · intro h x; simpa [h] using (Finset.mem_univ x)
  · intro h; ext x; constructor <;> intro hx
    · trivial
    · exact h x

lemma Finset.univ_eq_iff_subset {α : Type*} [Fintype α] (s : Finset α) :
    Finset.univ = s ↔ ∀ x, x ∈ s := by
  simpa [eq_comm] using (Finset.eq_univ_iff_forall (s := s))

lemma Finset.univ_subtype (s : Set α) [Fintype {x // s x}] :
    (Finset.univ : Finset {x // s x}) =
      (Finset.univ.filter fun x : α => s x).attach.map
        ⟨fun x => ⟨x.1, by simpa using x.2⟩, by
          intro x y h; cases x; cases y; cases h; rfl⟩ := by
  sorry

lemma Finset.univ_filter_card {α : Type*} [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    (Finset.univ.filter fun x : α => p x).card =
      Fintype.card {x // p x} := by
  sorry
