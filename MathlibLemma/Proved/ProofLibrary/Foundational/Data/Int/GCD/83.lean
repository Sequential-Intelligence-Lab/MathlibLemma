import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Int.exists_inv_mod_of_coprime_nat' {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) :
    ∃ b : ℤ, a * b ≡ 1 [ZMOD n] := by
  have h1 : IsCoprime (a : ℤ) (n : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    exact_mod_cast h
  rcases h1 with ⟨x, y, h2⟩
  use x
  have h3 : (a * x : ℤ) % (n : ℤ) = 1 % (n : ℤ) := by
    have h4 : (x * a : ℤ) + (y * (n : ℤ)) = 1 := by
      linarith
    have h6 : (x * a : ℤ) = 1 - (y * (n : ℤ)) := by
      linarith
    have h7 : (a * x : ℤ) = (x * a : ℤ) := by
      ring
    rw [h7]
    rw [h6]
    simp [Int.add_emod, Int.mul_emod, Int.sub_emod, pow_two]
    all_goals omega
  show a * x ≡ 1 [ZMOD n]
  exact h3
