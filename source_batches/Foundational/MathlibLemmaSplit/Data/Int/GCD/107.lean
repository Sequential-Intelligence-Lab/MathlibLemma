import Mathlib

lemma pow_mem_range_pow_of_gcd_one {α : Type*} [CommGroupWithZero α]
    {a : α} {m n : ℕ} (h : Nat.gcd m n = 1) :
    a ^ m ∈ Set.range (fun x => x ^ n) ↔ a ∈ Set.range (fun x => x ^ n) := by
  sorry
