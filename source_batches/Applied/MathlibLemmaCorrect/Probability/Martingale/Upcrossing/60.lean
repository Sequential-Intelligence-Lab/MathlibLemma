import Mathlib

lemma upcrossings_comp_add_const
    {Ω} {a b c : ℝ} {f : ℕ → Ω → ℝ} :
    upcrossings (a + c) (b + c) (fun n ω => f n ω + c) =
      upcrossings a b f := by
  sorry
