import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology


lemma Int.exists_inv_mod_of_coprime_nat {a n : ℤ} (h : Int.gcd a n = 1) :
    ∃ b : ℤ, a * b ≡ 1 [ZMOD n] := by
  have h1 : IsCoprime (a : ℤ) (n : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    exact h
  rcases h1 with ⟨s, t, ht⟩
  use s
  have h2 : a * s % n = 1 % n := by
    have eq1 : a * s + n * t = 1 := by 
      linarith
    have eq3 : a * s = 1 - n * t := by 
      linarith
    rw [eq3]
    simp [Int.add_emod, Int.mul_emod, Int.sub_emod]
    all_goals omega
  have h3 : (a * s : ℤ) ≡ (1 : ℤ) [ZMOD n] := by
    exact h2
  exact h3