import Mathlib

lemma Fin.eq_zero_of_val_eq_zero {n : ℕ} (i : Fin n) (h : i.val = 0) : i = 0 := by
  sorry

lemma Fin.eq_last_of_val_eq_sub_one {n : ℕ} (i : Fin (n + 1)) (h : i.val = n) : i = Fin.last n := by
  sorry

lemma Fin.ext_val_iff {n : ℕ} {i j : Fin n} : i.val = j.val ↔ i = j := by
  sorry

lemma Fin.val_inj_iff {n : ℕ} {i j : Fin n} : (i : ℕ) = j ↔ i = j := by
  sorry

lemma Fin.eq_iff_veq {n : ℕ} {i j : Fin n} : i = j ↔ (i : ℕ) = j := by
  sorry

lemma Fin.eq_of_le_of_not_lt {n : ℕ} {i j : Fin n} (h₁ : i ≤ j) (h₂ : ¬ i < j) : i = j := by
  sorry

lemma Fin.eq_of_lt_succ {n : ℕ} {i j : Fin (n + 1)} (h : i < j.succ) (h' : j ≤ i) : i = j := by
  sorry

lemma Fin.last_ne_zero {n : ℕ} [NeZero (n + 1)] : (Fin.last n : Fin (n + 1)) ≠ 0 := by
  sorry

lemma Fin.zero_lt_last' {n : ℕ} [NeZero (n + 1)] : (0 : Fin (n + 1)) < Fin.last n := by
  sorry

lemma Fin.lt_last_of_succ_le {n : ℕ} {i : Fin (n + 1)} (h : i.succ ≤ Fin.last n) : i < Fin.last n := by
  sorry

lemma Fin.succ_lt_last_iff {n : ℕ} {i : Fin n} : (i.succ : Fin (n + 1)) < Fin.last n ↔ i < Fin.last (n - 1) := by
  sorry

lemma Fin.val_lt_val_of_lt {n : ℕ} {i j : Fin n} (h : i < j) : i.val < j.val := by
  sorry

lemma Fin.val_le_val_of_le {n : ℕ} {i j : Fin n} (h : i ≤ j) : i.val ≤ j.val := by
  sorry

lemma Fin.lt_of_val_lt_val {n : ℕ} {i j : Fin n} (h : i.val < j.val) : i < j := by
  sorry

lemma Fin.le_of_val_le_val {n : ℕ} {i j : Fin n} (h : i.val ≤ j.val) : i ≤ j := by
  sorry

lemma Fin.eq_zero_or_eq_last {n : ℕ} (i : Fin (n + 1)) (h₀ : i ≤ 0) (h₁ : Fin.last n ≤ i) :
    i = 0 ∨ i = Fin.last n := by
  sorry

lemma Fin.succ_eq_last_iff {n : ℕ} {i : Fin n} : (i.succ : Fin (n + 1)) = Fin.last n ↔ i.val = n - 1 := by
  sorry

lemma Fin.pred_val {n : ℕ} {i : Fin (n + 1)} (h : i ≠ 0) : i.pred h = ⟨i.val - 1, by sorry⟩ := by
  sorry

lemma Fin.pred_succ {n : ℕ} (i : Fin n) : i.succ.pred (by intro h; simpa using congrArg Fin.val h) = i := by
  sorry

lemma Fin.succ_pred {n : ℕ} {i : Fin (n + 1)} (h : i ≠ 0) (h' : i ≠ Fin.last n) :
    (i.pred h).succ = i := by
  sorry

lemma Fin.pred_mono {n : ℕ} {i j : Fin (n + 1)} (hi : i ≠ 0) (hj : j ≠ 0) (hij : i ≤ j) :
    i.pred hi ≤ j.pred hj := by
  sorry

lemma Fin.succ_mono {n : ℕ} {i j : Fin n} (hij : i ≤ j) : i.succ ≤ j.succ := by
  sorry

lemma Fin.succ_strictMono {n : ℕ} {i j : Fin n} (hij : i < j) : i.succ < j.succ := by
  sorry

lemma Fin.succ_injective {n : ℕ} : Function.Injective (@Fin.succ n) := by
  sorry

lemma Fin.succ_ne_self {n : ℕ} {i : Fin n} : i.succ ≠ i.castSucc := by
  sorry

lemma Fin.castSucc_injective {n : ℕ} : Function.Injective (@Fin.castSucc n) := by
  sorry

lemma Fin.castSucc_surjective {n : ℕ} : Function.Surjective (@Fin.castSucc n) := by
  sorry

lemma Fin.castSucc_orderIso_subtype {n : ℕ} :
    OrderIso (Fin n) {i : Fin (n + 1) // i < Fin.last n} := by
  sorry

lemma Fin.castSucc_le_iff {n : ℕ} {i j : Fin n} :
    (Fin.castSucc i : Fin (n + 1)) ≤ Fin.castSucc j ↔ i ≤ j := by
  sorry

lemma Fin.castSucc_lt_iff {n : ℕ} {i j : Fin n} :
    (Fin.castSucc i : Fin (n + 1)) < Fin.castSucc j ↔ i < j := by
  sorry

lemma Fin.last_le_of_lt {n : ℕ} {i : Fin (n + 1)} (h : Fin.last n < i) : False := by
  sorry

lemma Fin.not_lt_zero {n : ℕ} (i : Fin n) : ¬ i < 0 := by
  sorry

lemma Fin.not_last_lt {n : ℕ} (i : Fin (n + 1)) : ¬ Fin.last n < i := by
  sorry

lemma Fin.zero_lt_iff_ne_zero {n : ℕ} [NeZero n] (i : Fin n) : 0 < i ↔ i ≠ 0 := by
  sorry

lemma Fin.lt_last_iff_ne_last' {n : ℕ} (i : Fin (n + 1)) : i < Fin.last n ↔ i ≠ Fin.last n := by
  sorry

lemma Fin.min_eq_left {n : ℕ} {i j : Fin n} (h : i ≤ j) : min i j = i := by
  sorry

lemma Fin.min_eq_right {n : ℕ} {i j : Fin n} (h : j ≤ i) : min i j = j := by
  sorry

lemma Fin.max_eq_left {n : ℕ} {i j : Fin n} (h : j ≤ i) : max i j = i := by
  sorry

lemma Fin.max_eq_right {n : ℕ} {i j : Fin n} (h : i ≤ j) : max i j = j := by
  sorry

lemma Fin.eq_zero_or_pos {n : ℕ} [NeZero n] (i : Fin n) : i = 0 ∨ 0 < i := by
  sorry

lemma Fin.eq_last_or_lt_last {n : ℕ} (i : Fin (n + 1)) : i = Fin.last n ∨ i < Fin.last n := by
  sorry

lemma Fin.exists_val_eq {n : ℕ} (k : ℕ) (hk : k < n) : ∃ i : Fin n, i.val = k := by
  sorry

lemma Fin.exists_eq_val {n : ℕ} (i : Fin n) : ∃ k : ℕ, k < n ∧ i = ⟨k, ‹k < n›⟩ := by
  sorry

lemma Fin.subsingleton_iff {n : ℕ} : Subsingleton (Fin n) ↔ n ≤ 1 := by
  sorry

lemma Fin.subsingleton_iff_zero_or_one {n : ℕ} :
    (Subsingleton (Fin n)) ↔ n = 0 ∨ n = 1 := by
  sorry

lemma Fin.card (n : ℕ) : Fintype.card (Fin n) = n := by
  sorry

lemma Fin.fintype {n : ℕ} : Fintype (Fin n) := by
  sorry

lemma Fin.range_eq_univ {n : ℕ} : (Set.range (fun k : Fin n => k) : Set (Fin n)) = Set.univ := by
  sorry

lemma Fin.image_val_univ {n : ℕ} :
    (Set.image (fun i : Fin n => (i.val : ℕ)) Set.univ) = {k | k < n} := by
  sorry

lemma Fin.mem_univ (n : ℕ) (i : Fin n) : i ∈ (Set.univ : Set (Fin n)) := by
  sorry

lemma Fin.forall_univ_iff {n : ℕ} {p : Fin n → Prop} :
    (∀ i : Fin n, p i) ↔ (∀ k < n, p ⟨k, ‹k < n›⟩) := by
  sorry

lemma Fin.exists_univ_iff {n : ℕ} {p : Fin n → Prop} :
    (∃ i : Fin n, p i) ↔ (∃ k < n, p ⟨k, ‹k < n›⟩) := by
  sorry

lemma Fin.isLeast_zero {n : ℕ} [NeZero n] : IsLeast (Set.univ : Set (Fin n)) 0 := by
  sorry

lemma Fin.isGreatest_last {n : ℕ} : IsGreatest (Set.univ : Set (Fin (n + 1))) (Fin.last n) := by
  sorry

lemma Fin.sup_univ_eq_last {n : ℕ} :
    sSup (Set.univ : Set (Fin (n + 1))) = Fin.last n := by
  sorry

lemma Fin.inf_univ_eq_zero {n : ℕ} [NeZero n] :
    sInf (Set.univ : Set (Fin n)) = 0 := by
  sorry

lemma Fin.monotone_val {n : ℕ} : Monotone (fun i : Fin n => i.val) := by
  sorry

lemma Fin.strictMono_val {n : ℕ} : StrictMono (fun i : Fin n => i.val) := by
  sorry

lemma Fin.map_val_embedding (n : ℕ) :
    (fun i : Fin n => i.val) = (OrderIso.toEquiv Fin.orderIsoSubtype).toEmbedding := by
  sorry

lemma Fin.cases_succ {n : ℕ} {C : Fin (n + 1) → Sort _}
    (h0 : C 0)
    (hs : ∀ i : Fin n, C i.succ) :
    ∀ i : Fin (n + 1), C i := by
  sorry

lemma Fin.rec_last {n : ℕ} {C : Fin (n + 1) → Sort _}
    (h0 : C 0)
    (hl : C (Fin.last n))
    (hs : ∀ i : Fin (n - 1), C (Fin.castLT i (by sorry))) :
    ∀ i : Fin (n + 1), C i := by
  sorry

lemma Fin.induction_on' {n : ℕ} {P : Fin (n + 1) → Prop}
    (h0 : P 0)
    (hs : ∀ i : Fin (n + 1), P i → i.succ ≤ Fin.last n → P i.succ) :
    ∀ i, P i := by
  sorry

lemma Fin.induction_strong {n : ℕ} {P : Fin n → Prop}
    (h0 : P 0)
    (hs : ∀ i, (∀ j < i, P j) → P i) :
    ∀ i, P i := by
  sorry

lemma Fin.rec_bot_top {n : ℕ} {C : Fin (n + 2) → Sort _}
    (h0 : C 0)
    (hl : C (Fin.last (n + 1)))
    (hs : ∀ i : Fin n, C (Fin.castSucc i.succ)) :
    ∀ i : Fin (n + 2), C i := by
  sorry

lemma Fin.equiv_finSucc (n : ℕ) :
    Fin (n + 1) ≃ Option (Fin n) := by
  sorry

lemma Fin.equiv_finTwo (n : ℕ) :
    Fin (n + 2) ≃ Sum (Fin n) (Fin 2) := by
  sorry

lemma Fin.castIso {m n : ℕ} (h : m = n) : Fin m ≃ Fin n := by
  sorry

lemma Fin.castIso_refl (n : ℕ) : Fin.castIso (rfl : n = n) = Equiv.refl (Fin n) := by
  sorry

lemma Fin.castIso_trans {l m n : ℕ} (h₁ : l = m) (h₂ : m = n) :
    (Fin.castIso h₁).trans (Fin.castIso h₂) = Fin.castIso (h₁.trans h₂) := by
  sorry

lemma Fin.orderIso_cast {m n : ℕ} (h : m = n) : Fin m ≃o Fin n := by
  sorry

lemma Fin.orderIso_cast_val {m n : ℕ} (h : m = n) (i : Fin m) :
    (Fin.orderIso_cast h i).val = i.val := by
  sorry

lemma Fin.succ_orderIso (n : ℕ) :
    Fin n ≃o {i : Fin (n + 1) // i ≠ 0} := by
  sorry

lemma Fin.pred_orderIso (n : ℕ) :
    Fin n ≃o {i : Fin (n + 1) // i ≠ Fin.last n} := by
  sorry

lemma Fin.rev_involutive {n : ℕ} : Function.Involutive (@Fin.rev n) := by
  sorry

lemma Fin.rev_injective {n : ℕ} : Function.Injective (@Fin.rev n) := by
  sorry

lemma Fin.rev_surjective {n : ℕ} : Function.Surjective (@Fin.rev n) := by
  sorry

lemma Fin.rev_strictMono {n : ℕ} : StrictAnti (@Fin.rev n) := by
  sorry

lemma Fin.rev_last {n : ℕ} : Fin.rev (Fin.last n) = 0 := by
  sorry

lemma Fin.rev_zero {n : ℕ} [NeZero n] : Fin.rev (0 : Fin n) = Fin.last (n - 1) := by
  sorry

lemma Fin.rev_le_rev {n : ℕ} {i j : Fin n} (h : i ≤ j) : Fin.rev j ≤ Fin.rev i := by
  sorry

lemma Fin.rev_lt_rev {n : ℕ} {i j : Fin n} (h : i < j) : Fin.rev j < Fin.rev i := by
  sorry

lemma Fin.succ_add {n : ℕ} (i j : Fin n) :
    i.succ + j.succ = (i + j).succ.succ := by
  sorry

lemma Fin.add_comm' {n : ℕ} (i j : Fin n) :
    i + j = j + i := by
  sorry

lemma Fin.add_left_cancel {n : ℕ} {i j k : Fin n} (h : i + j = i + k) : j = k := by
  sorry

lemma Fin.add_right_cancel {n : ℕ} {i j k : Fin n} (h : i + k = j + k) : i = j := by
  sorry

lemma Fin.add_left_cancel_iff {n : ℕ} {i j k : Fin n} :
    i + j = i + k ↔ j = k := by
  sorry

lemma Fin.add_right_cancel_iff {n : ℕ} {i j k : Fin n} :
    i + k = j + k ↔ i = j := by
  sorry

lemma Fin.mul_left_cancel {n : ℕ} {i j k : Fin n} (hk : k ≠ 0) (h : i * k = j * k) : i = j := by
  sorry

lemma Fin.mul_right_cancel {n : ℕ} {i j k : Fin n} (hk : k ≠ 0) (h : k * i = k * j) : i = j := by
  sorry

lemma Fin.succ_add_one {n : ℕ} (i : Fin n) : i.succ + 1 = (i + 1).succ := by
  sorry

lemma Fin.one_add_succ {n : ℕ} (i : Fin n) : 1 + i.succ = (1 + i).succ := by
  sorry

lemma Fin.succ_add_succ {n : ℕ} (i j : Fin n) :
    i.succ + j.succ = (i + j + 1).succ := by
  sorry

lemma Fin.mul_val_eq_val_mul {n : ℕ} (i j : Fin n) :
    (i * j).val = (i.val * j.val) % n := by
  sorry

lemma Fin.pow_val_eq_val_pow {n : ℕ} (i : Fin n) (k : ℕ) :
    (i ^ k).val = i.val ^ k % n := by
  sorry

lemma Fin.sub_eq_zero_of_le {n : ℕ} {i j : Fin n} (h : j ≤ i) :
    i - j = ⟨i.val - j.val, by sorry⟩ := by
  sorry

lemma Fin.sub_self {n : ℕ} (i : Fin n) : i - i = 0 := by
  sorry

lemma Fin.sub_eq_iff_eq_add {n : ℕ} {i j k : Fin n} :
    i - j = k ↔ i = k + j := by
  sorry

lemma Fin.add_eq_iff_eq_sub {n : ℕ} {i j k : Fin n} :
    i + j = k ↔ i = k - j := by
  sorry

lemma Fin.val_sub_eq_val_sub {n : ℕ} {i j : Fin n} (hij : j ≤ i) :
    (i - j).val = i.val - j.val := by
  sorry

lemma Fin.succ_inj {n : ℕ} {i j : Fin n} : i.succ = j.succ ↔ i = j := by
  sorry

lemma Fin.pred_inj {n : ℕ} {i j : Fin (n + 1)} (hi : i ≠ 0) (hj : j ≠ 0) :
    i.pred hi = j.pred hj ↔ i = j := by
  sorry

lemma Fin.cast_mk {n m : ℕ} (h : n = m) (k : ℕ) (hk : k < n) :
    Fin.cast h ⟨k, hk⟩ = ⟨k, by simpa [h] using hk⟩ := by
  sorry

lemma Fin.cast_val {n m : ℕ} (h : n = m) (i : Fin n) :
    (Fin.cast h i).val = i.val := by
  sorry

lemma Fin.cast_mono {m n : ℕ} (h : m ≤ n) :
    (Fin.castLE h : Fin m → Fin n) = fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ := by
  sorry

lemma Fin.castLE_injective {m n : ℕ} (h : m ≤ n) :
    Function.Injective (Fin.castLE h) := by
  sorry

lemma Fin.castLE_strictMono {m n : ℕ} (h : m ≤ n) :
    StrictMono (Fin.castLE h) := by
  sorry

lemma Fin.castLT_val {n : ℕ} {i : Fin n} {h : i.val < n} :
    (Fin.castLT i h).val = i.val := by
  sorry

lemma Fin.castLT_injective {n : ℕ} {s : Set (Fin n)} (hs : ∀ i ∈ s, i.val < n) :
    Function.Injective (fun i : {x // x ∈ s} => Fin.castLT i.1 (hs _ i.2)) := by
  sorry

lemma Fin.eq_zero_of_lt_succ {n : ℕ} {i : Fin (n + 1)} (h : i < 1) : i = 0 := by
  sorry

lemma Fin.eq_last_of_not_lt_last {n : ℕ} {i : Fin (n + 1)} (h : ¬ i < Fin.last n) :
    i = Fin.last n := by
  sorry

lemma Fin.succ_lt_iff {n : ℕ} {i j : Fin n} :
    i.succ < j.succ ↔ i < j := by
  sorry

lemma Fin.succ_le_iff {n : ℕ} {i j : Fin n} :
    i.succ ≤ j.succ ↔ i ≤ j := by
  sorry
