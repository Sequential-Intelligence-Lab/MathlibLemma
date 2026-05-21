import Mathlib

lemma diag_diagonal_map_fixed2
    {α β ι : Type _} [Zero α] [Zero β] [DecidableEq ι]
    {f : α → β} (hf : f 0 = 0) (d : ι → α) :
    Matrix.diag ((Matrix.diagonal d).map f) = fun i => f (d i) := by
  let _ := hf
  simpa using (Matrix.diag_map (A := Matrix.diagonal d) (f := f))
