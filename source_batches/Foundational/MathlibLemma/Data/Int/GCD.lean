import Mathlib

lemma Nat.gcdA_comm (x y : ℕ) : Nat.gcdA x y = Nat.gcdB y x := by
  sorry

lemma Nat.gcdB_comm (x y : ℕ) : Nat.gcdB x y = Nat.gcdA y x := by
  sorry

lemma Nat.gcdA_succ_left (x y : ℕ) :
    Nat.gcdA (x.succ) y = Nat.gcdA x y ∨ Nat.gcdA (x.succ) y = Nat.gcdA x y + Nat.gcdB x y := by
  sorry

lemma Nat.gcdB_succ_right (x y : ℕ) :
    Nat.gcdB x (y.succ) = Nat.gcdB x y ∨ Nat.gcdB x (y.succ) = Nat.gcdA x y + Nat.gcdB x y := by
  sorry

lemma Nat.gcdA_self (n : ℕ) : Nat.gcdA n n = 0 := by
  sorry

lemma Nat.gcdB_self (n : ℕ) : Nat.gcdB n n = 1 := by
  sorry

lemma Nat.gcdA_mul_left (a x y : ℕ) :
    Nat.gcdA (a * x) (a * y) = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_mul_left (a x y : ℕ) :
    Nat.gcdB (a * x) (a * y) = Nat.gcdB x y := by
  sorry

lemma Nat.gcdA_eq_zero_iff (x y : ℕ) :
    Nat.gcdA x y = 0 ↔ Nat.gcd x y ∣ y := by
  sorry

lemma Nat.gcdB_eq_zero_iff (x y : ℕ) :
    Nat.gcdB x y = 0 ↔ Nat.gcd x y ∣ x := by
  sorry

lemma Nat.gcdA_neg_right (x y : ℕ) :
    Nat.gcdA x y = -Nat.gcdA x y ↔ Nat.gcd x y = 0 := by
  sorry

lemma Nat.gcdB_neg_right (x y : ℕ) :
    Nat.gcdB x y = -Nat.gcdB x y ↔ Nat.gcd x y = 0 := by
  sorry

lemma Nat.gcdA_add_right (x y z : ℕ) :
    Nat.gcdA x (y + z * x) = Nat.gcdA x y + z * Nat.gcdB x y := by
  sorry

lemma Nat.gcdB_add_right (x y z : ℕ) :
    Nat.gcdB x (y + z * x) = Nat.gcdB x y := by
  sorry

lemma Nat.gcdA_add_left (x y z : ℕ) :
    Nat.gcdA (x + z * y) y = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_add_left (x y z : ℕ) :
    Nat.gcdB (x + z * y) y = Nat.gcdB x y + z * Nat.gcdA x y := by
  sorry

lemma Nat.gcdA_coprime (x y : ℕ) (h : Nat.Coprime x y) :
    x * Nat.gcdA x y ≡ 1 [ZMOD y] := by
  sorry

lemma Nat.gcdB_coprime (x y : ℕ) (h : Nat.Coprime x y) :
    y * Nat.gcdB x y ≡ 1 [ZMOD x] := by
  sorry

lemma Nat.gcdA_mod_right (x y : ℕ) :
    Nat.gcdA x (y % x) = Nat.gcdA x y + (y / x) * Nat.gcdB x y := by
  sorry

lemma Nat.gcdB_mod_right (x y : ℕ) :
    Nat.gcdB x (y % x) = Nat.gcdB x y := by
  sorry

lemma Nat.gcdA_bound_abs (x y : ℕ) :
    |Nat.gcdA x y| ≤ y := by
  sorry

lemma Nat.gcdB_bound_abs (x y : ℕ) :
    |Nat.gcdB x y| ≤ x := by
  sorry

lemma Nat.gcdA_eq_one_of_coprime_left {x y : ℕ} (h : Nat.Coprime x y) :
    Nat.gcdA x y ≡ Nat.gcdA x 1 [ZMOD y] := by
  sorry

lemma Nat.gcdB_eq_one_of_coprime_right {x y : ℕ} (h : Nat.Coprime x y) :
    Nat.gcdB x y ≡ Nat.gcdB 1 y [ZMOD x] := by
  sorry

lemma Nat.gcdA_pos_of_pos_left (x y : ℕ) (hx : 0 < x) :
    Nat.gcdA x y ≥ 0 := by
  sorry

lemma Nat.gcdB_pos_of_pos_right (x y : ℕ) (hy : 0 < y) :
    Nat.gcdB x y ≥ 0 := by
  sorry

lemma Nat.gcdA_mul_gcd (x y : ℕ) :
    Nat.gcdA x y * Nat.gcd x y = (Nat.gcd x y).gcdA (x / Nat.gcd x y) := by
  sorry

lemma Nat.gcdB_mul_gcd (x y : ℕ) :
    Nat.gcdB x y * Nat.gcd x y = (Nat.gcd x y).gcdB (y / Nat.gcd x y) := by
  sorry

lemma Nat.gcdA_pow (x y k : ℕ) :
    Nat.gcdA (x^k) (y^k) = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_pow (x y k : ℕ) :
    Nat.gcdB (x^k) (y^k) = Nat.gcdB x y := by
  sorry

lemma Nat.exists_gcdA_eq_one_of_coprime (x y : ℕ) (h : Nat.Coprime x y) :
    ∃ a, x * a + y * Nat.gcdB x y = 1 := by
  sorry

lemma Nat.exists_gcdB_eq_one_of_coprime (x y : ℕ) (h : Nat.Coprime x y) :
    ∃ b, x * Nat.gcdA x y + y * b = 1 := by
  sorry

lemma Nat.gcdA_eq_zero_of_dvd (x y : ℕ) (h : x ∣ y) :
    Nat.gcdA x y = 0 := by
  sorry

lemma Nat.gcdB_eq_one_of_dvd (x y : ℕ) (h : x ∣ y) (hx : x ≠ 0) :
    Nat.gcdB x y = 1 := by
  sorry

lemma Nat.gcdA_le (x y : ℕ) :
    |Nat.gcdA x y| ≤ Nat.gcd x y := by
  sorry

lemma Nat.gcdB_le (x y : ℕ) :
    |Nat.gcdB x y| ≤ Nat.gcd x y := by
  sorry

lemma Nat.gcdA_eq_of_mul_eq_gcd {x y a : ℕ} (h : x * a + y * Nat.gcdB x y = Nat.gcd x y) :
    a = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_eq_of_mul_eq_gcd {x y b : ℕ} (h : x * Nat.gcdA x y + y * b = Nat.gcd x y) :
    b = Nat.gcdB x y := by
  sorry

lemma Nat.exists_gcdA_gcdB_unique (x y : ℕ) :
    ∀ a b, x * a + y * b = Nat.gcd x y →
      a ≡ Nat.gcdA x y [ZMOD y / Nat.gcd x y] ∧
      b ≡ Nat.gcdB x y [ZMOD x / Nat.gcd x y] := by
  sorry

lemma Nat.gcdA_eq_iff (x y : ℕ) (a : ℤ) :
    a = Nat.gcdA x y ↔ (Nat.gcd x y : ℤ) = x * a + y * Nat.gcdB x y := by
  sorry

lemma Nat.gcdB_eq_iff (x y : ℕ) (b : ℤ) :
    b = Nat.gcdB x y ↔ (Nat.gcd x y : ℤ) = x * Nat.gcdA x y + y * b := by
  sorry

lemma Nat.gcdA_mul_right_cancel (x y k : ℕ) (hk : k ≠ 0) :
    Nat.gcdA (x * k) (y * k) = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_mul_right_cancel (x y k : ℕ) (hk : k ≠ 0) :
    Nat.gcdB (x * k) (y * k) = Nat.gcdB x y := by
  sorry

lemma Nat.gcdA_symm (x y : ℕ) :
    x * Nat.gcdA x y + y * Nat.gcdB x y =
    y * Nat.gcdA y x + x * Nat.gcdB y x := by
  sorry

lemma Nat.gcdA_lt (x y : ℕ) :
    |Nat.gcdA x y| < x + y + 1 := by
  sorry

lemma Nat.gcdB_lt (x y : ℕ) :
    |Nat.gcdB x y| < x + y + 1 := by
  sorry

lemma Nat.gcdA_smul {R} [Semiring R] (x y : ℕ) (r : R) :
    (r * (Nat.gcdA x y)) = (Nat.gcdA x y) * r := by
  sorry

lemma Nat.gcdB_smul {R} [Semiring R] (x y : ℕ) (r : R) :
    (r * (Nat.gcdB x y)) = (Nat.gcdB x y) * r := by
  sorry

lemma Nat.gcdA_eq_gcdA_mul_right (x y k : ℕ) (hk : Nat.Coprime k (Nat.gcd x y)) :
    Nat.gcdA (x * k) (y * k) = Nat.gcdA x y := by
  sorry

lemma Nat.gcdB_eq_gcdB_mul_right (x y k : ℕ) (hk : Nat.Coprime k (Nat.gcd x y)) :
    Nat.gcdB (x * k) (y * k) = Nat.gcdB x y := by
  sorry

lemma Int.gcdA_add_right (x y z : ℤ) :
    Int.gcdA x (y + z * x) = Int.gcdA x y + z * Int.gcdB x y := by
  sorry

lemma Int.gcdB_add_right (x y z : ℤ) :
    Int.gcdB x (y + z * x) = Int.gcdB x y := by
  sorry

lemma Int.gcdA_add_left (x y z : ℤ) :
    Int.gcdA (x + z * y) y = Int.gcdA x y := by
  sorry

lemma Int.gcdB_add_left (x y z : ℤ) :
    Int.gcdB (x + z * y) y = Int.gcdB x y + z * Int.gcdA x y := by
  sorry

lemma Int.gcdA_zero_left (x : ℤ) : Int.gcdA 0 x = 0 := by
  sorry

lemma Int.gcdB_zero_left (x : ℤ) : Int.gcdB 0 x = 1 := by
  sorry

lemma Int.gcdA_zero_right (x : ℤ) (hx : x ≠ 0) :
    Int.gcdA x 0 = sign x := by
  sorry

lemma Int.gcdB_zero_right (x : ℤ) (hx : x ≠ 0) :
    Int.gcdB x 0 = 0 := by
  sorry

lemma Int.gcdA_neg_left (x y : ℤ) :
    Int.gcdA (-x) y = -Int.gcdA x y := by
  sorry

lemma Int.gcdB_neg_left (x y : ℤ) :
    Int.gcdB (-x) y = Int.gcdB x y := by
  sorry

lemma Int.gcdA_neg_right (x y : ℤ) :
    Int.gcdA x (-y) = Int.gcdA x y := by
  sorry

lemma Int.gcdB_neg_right (x y : ℤ) :
    Int.gcdB x (-y) = -Int.gcdB x y := by
  sorry

lemma Int.gcdA_comm (x y : ℤ) :
    Int.gcdA x y = Int.gcdB y x := by
  sorry

lemma Int.gcdB_comm (x y : ℤ) :
    Int.gcdB x y = Int.gcdA y x := by
  sorry

lemma Int.gcdA_self (x : ℤ) : Int.gcdA x x = 0 := by
  sorry

lemma Int.gcdB_self (x : ℤ) : Int.gcdB x x = sign x := by
  sorry

lemma Int.gcdA_coprime (x y : ℤ) (h : Int.gcd x y = 1) :
    x * Int.gcdA x y ≡ 1 [ZMOD y] := by
  sorry

lemma Int.gcdB_coprime (x y : ℤ) (h : Int.gcd x y = 1) :
    y * Int.gcdB x y ≡ 1 [ZMOD x] := by
  sorry

lemma Int.gcdA_bound (x y : ℤ) :
    |Int.gcdA x y| ≤ |y| := by
  sorry

lemma Int.gcdB_bound (x y : ℤ) :
    |Int.gcdB x y| ≤ |x| := by
  sorry

lemma Int.gcdA_eq_zero_iff (x y : ℤ) :
    Int.gcdA x y = 0 ↔ Int.gcd x y ∣ y := by
  sorry

lemma Int.gcdB_eq_zero_iff (x y : ℤ) :
    Int.gcdB x y = 0 ↔ Int.gcd x y ∣ x := by
  sorry

lemma Int.gcdA_unique (x y a : ℤ) :
    (Int.gcd x y : ℤ) = x * a + y * Int.gcdB x y → a ≡ Int.gcdA x y [ZMOD (y / Int.gcd x y)] := by
  sorry

lemma Int.gcdB_unique (x y b : ℤ) :
    (Int.gcd x y : ℤ) = x * Int.gcdA x y + y * b → b ≡ Int.gcdB x y [ZMOD (x / Int.gcd x y)] := by
  sorry

lemma Int.gcdA_mul_right_cancel (x y k : ℤ) (hk : k ≠ 0) :
    Int.gcdA (x * k) (y * k) = Int.gcdA x y := by
  sorry

lemma Int.gcdB_mul_right_cancel (x y k : ℤ) (hk : k ≠ 0) :
    Int.gcdB (x * k) (y * k) = Int.gcdB x y := by
  sorry

lemma Int.gcdA_pow (x y : ℤ) (k : ℕ) :
    Int.gcdA (x^k) (y^k) = Int.gcdA x y := by
  sorry

lemma Int.gcdB_pow (x y : ℤ) (k : ℕ) :
    Int.gcdB (x^k) (y^k) = Int.gcdB x y := by
  sorry

lemma Int.gcdA_eq_of_mul_eq_gcd {x y a : ℤ}
    (h : (Int.gcd x y : ℤ) = x * a + y * Int.gcdB x y) :
    a = Int.gcdA x y := by
  sorry

lemma Int.gcdB_eq_of_mul_eq_gcd {x y b : ℤ}
    (h : (Int.gcd x y : ℤ) = x * Int.gcdA x y + y * b) :
    b = Int.gcdB x y := by
  sorry

lemma Int.exists_gcdA_eq_one_of_coprime (x y : ℤ) (h : Int.gcd x y = 1) :
    ∃ a, x * a + y * Int.gcdB x y = 1 := by
  sorry

lemma Int.exists_gcdB_eq_one_of_coprime (x y : ℤ) (h : Int.gcd x y = 1) :
    ∃ b, x * Int.gcdA x y + y * b = 1 := by
  sorry

lemma Int.exists_inv_mod_of_coprime_nat {a n : ℤ} (h : Int.gcd a n = 1) :
    ∃ b : ℤ, a * b ≡ 1 [ZMOD n] := by
  sorry

lemma Int.exists_inv_mod_of_coprime_nat' {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) :
    ∃ b : ℤ, a * b ≡ 1 [ZMOD n] := by
  sorry

lemma Int.gcd_le_of_dvd {a b d : ℤ} (hda : d ∣ a) (hdb : d ∣ b) :
    (d.natAbs ≤ Int.gcd a b) := by
  sorry

lemma Int.dvd_of_gcd_eq_one_left {a b c : ℤ} (hab : Int.gcd a b = 1)
    (h : a ∣ b * c) : a ∣ c := by
  sorry

lemma Int.dvd_of_gcd_eq_one_right {a b c : ℤ} (hab : Int.gcd a b = 1)
    (h : b ∣ a * c) : b ∣ c := by
  sorry

lemma Int.coprime_of_gcd_eq_one (a b : ℤ) (h : Int.gcd a b = 1) :
    IsCoprime a b := by
  sorry

lemma Int.gcd_eq_one_of_isCoprime {a b : ℤ} (h : IsCoprime a b) :
    Int.gcd a b = 1 := by
  sorry

lemma Int.gcd_dvd_iff' {a b c : ℤ} :
    Int.gcd a b ∣ c ↔ ∃ x y : ℤ, c = a * x + b * y := by
  sorry

lemma Int.gcd_mul_self_left (a b : ℤ) :
    Int.gcd (a * b) a = |a| := by
  sorry

lemma Int.gcd_mul_self_right (a b : ℤ) :
    Int.gcd a (a * b) = |a| := by
  sorry

lemma Int.gcd_mul_left_cancel {a b c : ℤ} (hc : c ≠ 0) :
    Int.gcd (c * a) (c * b) = |c| * Int.gcd a b := by
  sorry

lemma Int.gcd_mul_right_cancel {a b c : ℤ} (hc : c ≠ 0) :
    Int.gcd (a * c) (b * c) = |c| * Int.gcd a b := by
  sorry

lemma Int.gcd_eq_gcd_mul_left {a b c : ℤ} (hc : c ∣ a) (hc' : c ∣ b) :
    Int.gcd a b = |c| * Int.gcd (a / c) (b / c) := by
  sorry

lemma Int.gcd_eq_gcd_mul_right {a b c : ℤ} (hc : c ∣ a) (hc' : c ∣ b) :
    Int.gcd a b = |c| * Int.gcd (a / c) (b / c) := by
  sorry

lemma Int.gcd_pow_right (a b : ℤ) (n : ℕ) :
    Int.gcd a (b^n) = Int.gcd a b := by
  sorry

lemma Int.gcd_pow_left (a b : ℤ) (n : ℕ) :
    Int.gcd (a^n) b = Int.gcd a b := by
  sorry

lemma pow_gcd_eq_one' {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hn : x ^ n = 1) :
    x ^ Nat.gcd m n = 1 := by
  sorry

lemma pow_lcm_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hn : x ^ n = 1) :
    x ^ Nat.lcm m n = 1 := by
  sorry

lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  sorry

lemma pow_orderOf_gcd {G : Type*} [Group G] (x : G) (n : ℕ) :
    x ^ Nat.gcd (orderOf x) n = 1 := by
  sorry

lemma pow_eq_one_of_pow_gcd_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (h : x ^ Nat.gcd m n = 1) (hm : Nat.gcd m n ∣ m) :
    x ^ m = 1 := by
  sorry

lemma pow_eq_pow_of_pow_gcd_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (h : x ^ Nat.gcd m n = 1) :
    x ^ m = x ^ n ↔ x ^ (m - n) = 1 := by
  sorry

lemma pow_eq_one_mod {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hdiv : m ∣ n) :
    x ^ n = 1 := by
  sorry

lemma Commute.pow_eq_pow_iff_of_coprime' {M : Type*} [GroupWithZero M]
    {a b : M} {m n : ℕ} (h : Commute a b) (hc : Nat.Coprime m n) :
    a ^ m = b ^ n ↔ ∃ c, a = c ^ n ∧ b = c ^ m := by
  sorry

lemma pow_mem_range_pow_of_coprime' {α : Type*} [CommGroupWithZero α]
    {a : α} {m n : ℕ} (h : Nat.Coprime m n) :
    a ^ m ∈ Set.range (fun x => x ^ n) ↔ a ∈ Set.range (fun x => x ^ n) := by
  sorry

lemma pow_mem_range_pow_of_gcd_one {α : Type*} [CommGroupWithZero α]
    {a : α} {m n : ℕ} (h : Nat.gcd m n = 1) :
    a ^ m ∈ Set.range (fun x => x ^ n) ↔ a ∈ Set.range (fun x => x ^ n) := by
  sorry

lemma pow_eq_pow_iff_of_gcd_one {α : Type*} [CommGroupWithZero α]
    {a b : α} {m n : ℕ} (h : Nat.gcd m n = 1) :
    a ^ m = b ^ n ↔ ∃ c, a = c ^ n ∧ b = c ^ m := by
  sorry

lemma pow_gcd_mem_subgroup {G : Type*} [Group G] {x : G} {S : Set G}
    (hS : IsClosedSubgroup S) {m n : ℕ}
    (hm : x ^ m ∈ S) (hn : x ^ n ∈ S) :
    x ^ Nat.gcd m n ∈ S := by
  sorry

lemma exists_mul_emod_eq_gcd' {k n : ℕ} (hk : Nat.gcd n k < k) :
    ∃ m : ℤ, (n : ℤ) * m % k = Nat.gcd n k := by
  sorry

lemma exists_mul_emod_eq_one_of_coprime' {k n : ℕ} (hkn : Nat.Coprime n k) (hk : 1 < k) :
    ∃ m : ℤ, (n : ℤ) * m % k = 1 := by
  sorry
