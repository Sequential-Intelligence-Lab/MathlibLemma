import Mathlib

lemma upcrossingsBefore_comp_add_const
    {Ω} {a b c : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω} :
    upcrossingsBefore (a + c) (b + c) (fun n ω => f n ω + c) N ω =
      upcrossingsBefore a b f N ω := by
  sorry
