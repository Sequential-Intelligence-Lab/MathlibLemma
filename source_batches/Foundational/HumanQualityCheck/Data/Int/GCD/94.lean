import Mathlib

lemma Int.gcd_eq_gcd_mul_left {a b c : ℤ} (hc : c ∣ a) (hc' : c ∣ b) :
    Int.gcd a b = |c| * Int.gcd (a / c) (b / c) := by
      -- First prove the identity in `ℕ`.
      have hNat : Int.gcd a b = c.natAbs * Int.gcd (a / c) (b / c) := by
            -- Rewrite `a` and `b` using Euclidean division by the common divisor `c`.
            have ha : a / c * c = a := Int.ediv_mul_cancel hc
            have hb : b / c * c = b := Int.ediv_mul_cancel hc'
            -- Unfold `Int.gcd` and use the corresponding `Nat.gcd` factorization.
            simp [Int.gcd_def] at *
            calc
                  Nat.gcd a.natAbs b.natAbs
                              = Nat.gcd ((a / c * c).natAbs) ((b / c * c).natAbs) := by
                                          simpa [ha, hb]
                  _ = Nat.gcd ((a / c).natAbs * c.natAbs) ((b / c).natAbs * c.natAbs) := by
                        simp [Int.natAbs_mul]
                  _ = Nat.gcd (c.natAbs * (a / c).natAbs) (c.natAbs * (b / c).natAbs) := by
                        ac_rfl
                  _ = c.natAbs * Nat.gcd ((a / c).natAbs) ((b / c).natAbs) := by
                        simpa using (Nat.gcd_mul_left c.natAbs ((a / c).natAbs) ((b / c).natAbs))
      -- Now cast the `ℕ` identity to `ℤ`, and rewrite `c.natAbs` as `|c|`.
      have hZ : (Int.gcd a b : ℤ) = (c.natAbs : ℤ) * (Int.gcd (a / c) (b / c) : ℤ) := by
            exact_mod_cast hNat
      simpa using hZ
