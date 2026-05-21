import Mathlib

lemma Real.summable_pow_div_nat {α : Type*} [NormedField α]
    (x : α) (q : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n : α) ^ q‖ := by
  sorry
