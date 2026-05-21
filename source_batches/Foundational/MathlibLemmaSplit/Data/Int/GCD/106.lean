import Mathlib

lemma pow_mem_range_pow_of_coprime' {α : Type*} [CommGroupWithZero α]
    {a : α} {m n : ℕ} (h : Nat.Coprime m n) :
    a ^ m ∈ Set.range (fun x => x ^ n) ↔ a ∈ Set.range (fun x => x ^ n) := by
  sorry
