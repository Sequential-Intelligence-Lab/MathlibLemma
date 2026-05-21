import Mathlib

lemma Filter.atTop_comp_mono_nat {f : ℕ → ℕ}
    (hf : Monotone f) :
    Filter.comap f Filter.atTop = Filter.atTop := by
  sorry
