import Mathlib

lemma Filter.ker_eq_ker {α} {f g : Filter α} (h : f = g) :
    f.ker = g.ker := by
  simpa [h]