import Mathlib

variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/

lemma Seq.length'_ne_top_iff_terminates (s : Seq α) :
    s.length' ≠ ⊤ ↔ s.Terminates := by
  sorry

lemma Seq.length'_eq_top_iff_not_terminates (s : Seq α) :
    s.length' = ⊤ ↔ ¬ s.Terminates := by
  sorry

lemma Seq.length'_monotone_of_prefix
    {s t : Seq α} (h : ∀ n x, s.get? n = some x → t.get? n = some x) :
    s.length' ≤ t.length' := by
  sorry

lemma Seq.length'_eq_iff_same_values
    {s t : Seq α} (hs : s.Terminates) (ht : t.Terminates)
    (h : ∀ n, s.get? n = t.get? n) :
    s.length hs = t.length ht := by
  sorry

lemma Seq.length'_map_le (f : α → β) (s : Seq α) :
    (s.map f).length' ≤ s.length' := by
  sorry

lemma Seq.length_eq_length_iff
    {s t : Seq α} {hs : s.Terminates} {ht : t.Terminates} :
    s.length hs = t.length ht ↔ s.length' = t.length' := by
  sorry

lemma Seq.length'_strict_mono_of_strict_prefix
    {s t : Seq α}
    (hsub : ∀ n x, s.get? n = some x → t.get? n = some x)
    (hstrict : ∃ n, s.get? n = none ∧ ∃ x, t.get? n = some x) :
    s.length' < t.length' := by
  sorry

lemma Seq.length_le_of_all_terminatedAt
    {s : Seq α} {n : ℕ}
    (h : ∀ m, s.TerminatedAt m → m ≤ n) :
    ∀ hs : s.Terminates, s.length hs ≤ n := by
  sorry

lemma Seq.terminates_of_exists_terminatedAt_ge
    {s : Seq α} (h : ∃ n, s.TerminatedAt n ∧ ∀ m ≥ n, s.TerminatedAt m) :
    s.Terminates := by
  sorry

lemma Seq.TerminatedAt.mono {s : Seq α} {m n : ℕ}
    (h : s.TerminatedAt m) (hmn : m ≤ n) :
    s.TerminatedAt n := by
  sorry

lemma Seq.TerminatedAt.not_get?_some
    {s : Seq α} {n k : ℕ} (ht : s.TerminatedAt n) (hk : k ≥ n) :
    s.get? k = none := by
  sorry

lemma Seq.not_TerminatedAt_iff_exists_get?_some
    {s : Seq α} {n : ℕ} :
    ¬ s.TerminatedAt n ↔ ∃ k ≥ n, ∃ x, s.get? k = some x := by
  sorry

lemma Seq.Terminates.exists_max_length
    {s : Seq α} (hs : s.Terminates) :
    ∃ n, s.TerminatedAt n ∧ ∀ m, s.TerminatedAt m → m ≤ n := by
  sorry

/-
Lemmas about nil, cons, basic structure
-/

lemma Seq.cons_ne_nil (x : α) (s : Seq α) :
    Seq.cons x s ≠ Seq.nil := by
  sorry

lemma Seq.nil_ne_cons (x : α) (s : Seq α) :
    Seq.nil ≠ Seq.cons x s := by
  sorry

lemma Seq.eq_nil_or_exists_cons (s : Seq α) :
    s = Seq.nil ∨ ∃ x s', s = Seq.cons x s' := by
  sorry

lemma Seq.cons_injective_left {x y : α} {s t : Seq α}
    (h : Seq.cons x s = Seq.cons y t) :
    x = y := by
  sorry

lemma Seq.cons_injective_right {x y : α} {s t : Seq α}
    (h : Seq.cons x s = Seq.cons y t) :
    s = t := by
  sorry

lemma Seq.cons_injective (x : α) :
    Function.Injective fun s : Seq α => Seq.cons x s := by
  sorry

/-
Lemmas relating get? and equality
-/

lemma Seq.ext_get? {s t : Seq α}
    (h : ∀ n, s.get? n = t.get? n) : s = t := by
  sorry

lemma Seq.eq_of_prefix_get?
    {s t : Seq α}
    (h : ∀ n x, s.get? n = some x → t.get? n = some x)
    (hlen : t.length' ≤ s.length') :
    s = t := by
  sorry

lemma Seq.get?_eq_get?_of_prefix
    {s t : Seq α}
    (h : ∀ n x, s.get? n = some x → t.get? n = some x)
    {n} (ht : t.TerminatedAt n) :
    s.get? n = none := by
  sorry

/-
Take / Drop and length, get?
-/

lemma Seq.get?_take_lt
    (s : Seq α) (n m : ℕ) (h : m < n) :
    (s.take n)[m]? = s.get? m := by
  sorry

lemma Seq.get?_take_ge
    (s : Seq α) (n m : ℕ) (h : m ≥ n) :
    (s.take n)[m]? = none := by
  sorry

lemma Seq.length_take_eq_min
    (s : Seq α) (n : ℕ) :
    (s.take n).length' = min s.length' n := by
  sorry

lemma Seq.Terminates_of_terminates_take
    {s : Seq α} {n : ℕ}
    (h : (s.take n).Terminates)
    (hfull : ∀ m, m < n → ∃ x, s.get? m = some x) :
    s.Terminates := by
  sorry

lemma Seq.drop_of_ge_length'
    {s : Seq α} {n : ℕ}
    (h : s.length' ≤ n) :
    s.drop n = Seq.nil := by
  sorry

lemma Seq.drop_eq_self_of_le_zero
    (s : Seq α) {n : ℕ} (h : n = 0) :
    s.drop n = s := by
  sorry

lemma Seq.take_drop_add
    (s : Seq α) (n m : ℕ) :
    (s.drop n).take m = (s.take (n + m)).drop n := by
  sorry

lemma Seq.drop_take_le
    (s : Seq α) {n m : ℕ} (hmn : m ≤ n) :
    (s.take n).drop m = (s.drop m).take (n - m) := by
  sorry

lemma Seq.drop_add
    (s : Seq α) (m n : ℕ) :
    s.drop (m + n) = (s.drop m).drop n := by
  sorry

lemma Seq.take_succ_subset_take
    (s : Seq α) (n : ℕ) :
    ∀ x ∈ s.take n, x ∈ s.take (n + 1) := by
  sorry

/-
Append and length, Terminates, get?, membership
-/

lemma Seq.length'_append
    (s t : Seq α) :
    (Seq.append s t).length' =
      if s.Terminates then s.length' + t.length'
      else ⊤ := by
  sorry

lemma Seq.TerminatedAt_append_left
    {s t : Seq α} {n : ℕ}
    (hs : s.TerminatedAt n) :
    (Seq.append s t).TerminatedAt n := by
  sorry

lemma Seq.TerminatedAt_append_right
    {s t : Seq α} {n : ℕ}
    (hs : s.Terminates) (ht : t.TerminatedAt n) :
    (Seq.append s t).TerminatedAt (s.length hs + n) := by
  sorry

lemma Seq.get?_append_left
    (s t : Seq α) (n : ℕ)
    (h : n < s.length') :
    (Seq.append s t).get? n = s.get? n := by
  sorry

lemma Seq.get?_append_right
    (s t : Seq α) (n : ℕ)
    (h : s.length' ≤ n) :
    (Seq.append s t).get? n = t.get? (n - s.length') := by
  sorry

lemma Seq.mem_append_right_iff
    {s t : Seq α} {a : α}
    (hnot : a ∉ s) :
    a ∈ Seq.append s t ↔ a ∈ t := by
  sorry

lemma Seq.append_terminates_iff
    {s t : Seq α} :
    (Seq.append s t).Terminates ↔ s.Terminates ∧ t.Terminates := by
  sorry

lemma Seq.append_injective_left
    (s : Seq α) :
    Function.Injective fun t : Seq α => Seq.append s t := by
  sorry

lemma Seq.append_injective_right
    (s : Seq α) (hs : s ≠ Seq.nil) :
    Function.Injective fun t : Seq α => Seq.append t s := by
  sorry

/-
Map, zipWith, zip, enum
-/

lemma Seq.map_injective
    {f : α → β} (hf : Function.Injective f) :
    Function.Injective (Seq.map f) := by
  sorry

lemma Seq.map_surjective
    {f : α → β} (hf : Function.Surjective f) :
    Function.Surjective (Seq.map f) := by
  sorry

lemma Seq.map_bijective
    {f : α → β} (hf : Function.Bijective f) :
    Function.Bijective (Seq.map f) := by
  sorry

lemma Seq.mem_map_iff
    {f : α → β} {s : Seq α} {b : β} :
    b ∈ Seq.map f s ↔ ∃ a ∈ s, f a = b := by
  sorry

lemma Seq.zipWith_comm
    (f : α → β → γ) (g : β → α → γ)
    (hcomm : ∀ a b, f a b = g b a)
    (s : Seq α) (t : Seq β) :
    Seq.zipWith f s t = Seq.zipWith g t s := by
  sorry

lemma Seq.zipWith_assoc
    (f : α → β → γ → δ)
    (s : Seq α) (t : Seq β) (u : Seq γ) :
    Seq.zipWith (fun a bc => f a bc.1 bc.2) s (Seq.zip t u)
      = Seq.zipWith (fun ab c => f ab.1 ab.2 c) (Seq.zip s t) u := by
  sorry

lemma Seq.zip_length'_eq_min
    (s : Seq α) (t : Seq β) :
    (Seq.zip s t).length' = min s.length' t.length' := by
  sorry

lemma Seq.enum_length'_eq (s : Seq α) :
    (Seq.enum s).length' = s.length' := by
  sorry

lemma Seq.enum_injective (s : Seq α) :
    Function.Injective (fun n => s.get? n) := by
  sorry

lemma Seq.enum_nodup (s : Seq α) :
    (Seq.enum s).Pairwise (fun a b => a.1 < b.1) := by
  sorry

/-
Join (Seq and Seq1)
-/

lemma Seq.length'_join_le
    (S : Seq (Seq1 α)) :
    (Seq.join S).length' ≤ (Seq.map (fun s : Seq1 α => (s.2 : Seq α).length') S).length' := by
  sorry

lemma Seq.join_terminates_iff
    (S : Seq (Seq1 α)) :
    (Seq.join S).Terminates ↔
      (∀ s ∈ S, (s.2 : Seq α).Terminates) ∧ S.Terminates := by
  sorry

lemma Seq.mem_join_iff
    {S : Seq (Seq1 α)} {a : α} :
    a ∈ Seq.join S ↔ ∃ s ∈ S, a ∈ (Seq1.toSeq s) := by
  sorry

lemma Seq1.toSeq_length'
    (s : Seq1 α) :
    (Seq1.toSeq s).length' = (s.2 : Seq α).length' + 1 := by
  sorry

lemma Seq1.map_injective
    {f : α → β} (hf : Function.Injective f) :
    Function.Injective (Seq1.map f) := by
  sorry

lemma Seq1.bind_ret_left
    (s : Seq1 α) :
    Seq1.bind s Seq1.ret = s := by
  sorry

lemma Seq1.map_bind
    (s : Seq1 α) (f : α → Seq1 β) (g : β → γ) :
    Seq1.map g (Seq1.bind s f) =
      Seq1.bind s (fun a => Seq1.map g (f a)) := by
  sorry

lemma Seq1.bind_map
    (s : Seq1 α) (f : α → β) (g : β → Seq1 γ) :
    Seq1.bind (Seq1.map f s) g =
      Seq1.bind s (g ∘ f) := by
  sorry

lemma Seq1.join_toSeq
    (S : Seq1 (Seq1 α)) :
    Seq1.toSeq (Seq1.join S)
      = Seq.join (Seq.cons S.1 S.2) := by
  sorry

/-
Fold
-/

lemma Seq.fold_snoc
    (s : Seq α) (init : β) (f : β → α → β) (x : α) :
    (Seq.append s (Seq.cons x Seq.nil)).fold init f
      = (s.fold init f).update 0 (fun b => f b x) := by
  sorry

lemma Seq.fold_constant
    (s : Seq α) (init : β) (c : β) :
    (s.fold init (fun _ _ => c)) = Seq.cons init (Seq.const c) := by
  sorry

lemma Seq.fold_eq_of_forall_eq
    (s t : Seq α) (init : β) (f : β → α → β)
    (h : ∀ n, s.get? n = t.get? n) :
    s.fold init f = t.fold init f := by
  sorry

/-
Update / set
-/

lemma Seq.update_id
    (s : Seq α) (n : ℕ) :
    s.update n (fun x => x) = s := by
  sorry

lemma Seq.update_comp
    (s : Seq α) (n : ℕ) (f g : α → α) :
    s.update n (g ∘ f) = (s.update n f).update n g := by
  sorry

lemma Seq.set_set
    (s : Seq α) (n : ℕ) (x y : α) :
    (s.set n x).set n y = s.set n y := by
  sorry

lemma Seq.update_other_index
    (s : Seq α) {m n : ℕ} (h : m ≠ n) (f : α → α) :
    (s.update n f).update m f = (s.update m f).update n f := by
  sorry

lemma Seq.set_eq_of_get?_eq
    {s : Seq α} {n : ℕ} {x : α}
    (h : s.get? n = some x) :
    s.set n x = s := by
  sorry

/-
All
-/

lemma Seq.all_iff_forall_get?
    {s : Seq α} {p : α → Prop} :
    (∀ x ∈ s, p x) ↔ ∀ n x, s.get? n = some x → p x := by
  sorry

lemma Seq.all_of_all_take
    {s : Seq α} {p : α → Prop}
    (h : ∀ n, ∀ x ∈ s.take n, p x) :
    ∀ x ∈ s, p x := by
  sorry

lemma Seq.all_map_iff'
    {s : Seq α} {f : α → β} {p : β → Prop} :
    (∀ y ∈ s.map f, p y) ↔ ∀ x ∈ s, p (f x) := by
  sorry

lemma Seq.all_append
    {s t : Seq α} {p : α → Prop} :
    (∀ x ∈ Seq.append s t, p x) ↔
      (∀ x ∈ s, p x) ∧ (∀ x ∈ t, p x) := by
  sorry

/-
Pairwise
-/

lemma Seq.Pairwise.imp
    {R S : α → α → Prop} {s : Seq α}
    (hR : s.Pairwise R)
    (himp : ∀ ⦃a b⦄, R a b → S a b) :
    s.Pairwise S := by
  sorry

lemma Seq.Pairwise_iff_forall
    {R : α → α → Prop} {s : Seq α} :
    s.Pairwise R ↔
      ∀ i j x y, i < j →
        s.get? i = some x →
        s.get? j = some y →
        R x y := by
  sorry

lemma Seq.Pairwise.and_left
    {R S : α → α → Prop} {s : Seq α}
    (hR : s.Pairwise R) (hS : s.Pairwise S) :
    s.Pairwise (fun a b => R a b ∧ S a b) := by
  sorry

lemma Seq.Pairwise.and_right
    {R S : α → α → Prop} {s : Seq α}
    (hR : s.Pairwise (fun a b => R a b ∧ S a b)) :
    s.Pairwise R := by
  sorry

lemma Seq.Pairwise.zip_left
    {R : α → α → Prop} {s : Seq α} {t : Seq β}
    (h : s.Pairwise R) :
    (Seq.zip s t).Pairwise (fun a b => R a.1 b.1) := by
  sorry

lemma Seq.Pairwise.zip_right
    {R : β → β → Prop} {s : Seq α} {t : Seq β}
    (h : t.Pairwise R) :
    (Seq.zip s t).Pairwise (fun a b => R a.2 b.2) := by
  sorry

lemma Seq.Pairwise_take
    {R : α → α → Prop} {s : Seq α}
    (h : s.Pairwise R) (n : ℕ) :
    (s.take n).Pairwise R := by
  sorry

/-
Interactions with List, Multiset, Finset, Set
-/

lemma Seq.toList_injective
    {s t : Seq α} {hs : s.Terminates} {ht : t.Terminates}
    (h : Seq.toList s hs = Seq.toList t ht) :
    s = t := by
  sorry

lemma Seq.mem_toList_iff
    {s : Seq α} {hs : s.Terminates} {a : α} :
    a ∈ Seq.toList s hs ↔ a ∈ s := by
  sorry

lemma Seq.nodup_toList_iff
    {s : Seq α} {hs : s.Terminates} :
    (Seq.toList s hs).Nodup ↔
      s.Pairwise (fun a b => a ≠ b) := by
  sorry

lemma Seq.finite_range_get?
    (s : Seq α) (hs : s.Terminates) :
    (Set.range fun n : ℕ => s.get? n).Finite := by
  sorry

lemma Seq.image_eq_setOf_mem
    (s : Seq α) (p : α → Prop) :
    {x | x ∈ s ∧ p x} =
      Set.range (fun n => if h : ∃ x, s.get? n = some x ∧ p x then Classical.choose h else
        (Classical.choice ⟨Classical.choice (Classical.propDecidable (True)), True.intro trivial⟩)) := by
  sorry

lemma Seq.toList_multiset_eq
    (s : Seq α) (hs : s.Terminates) :
    (Seq.toList s hs).toMultiset =
      {x // x ∈ s}.map ⟨Subtype.val, by intro; simp⟩ := by
  sorry

lemma Seq.card_finite_mem
    (s : Seq α) (hs : s.Terminates) :
    Fintype.card {x // x ∈ s} = (Seq.toList s hs).length := by
  sorry