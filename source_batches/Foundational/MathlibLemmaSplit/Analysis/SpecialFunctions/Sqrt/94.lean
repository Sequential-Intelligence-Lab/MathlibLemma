import Mathlib

lemma sqrt_map_sup {α} {f g : α → ℝ} :
    (fun x => √(max (f x) (g x))) = fun x => max (√(f x)) (√(g x)) := by
  sorry
