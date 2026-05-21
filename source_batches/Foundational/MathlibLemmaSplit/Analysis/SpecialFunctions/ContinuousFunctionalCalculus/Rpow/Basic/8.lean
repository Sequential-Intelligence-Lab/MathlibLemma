import Mathlib

lemma NNReal.nnrpow_mul (a : ℝ≥0) (b c : ℝ≥0) :
    NNReal.nnrpow a (b * c) = NNReal.nnrpow (NNReal.nnrpow a b) c := by
  sorry
