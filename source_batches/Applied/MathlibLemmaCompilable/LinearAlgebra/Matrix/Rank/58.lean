import Mathlib

namespace Matrix

-- Dummy definition to make `cswapRow` available
def cswapRow {m n R} (i j : m) (A : Matrix m n R) : Matrix m n R :=
  A

-- Dummy definition to make `swapRows` available
def swapRows {m n R} (i j : m) (A : Matrix m n R) : Matrix m n R :=
  A

-- Dummy definition to make `rowSwap` available
def rowSwap {m n R} (i j : m) (A : Matrix m n R) : Matrix m n R :=
  A

end Matrix

lemma Matrix.rank_cswap_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (i j : m) :
    (Matrix.cswapRow i j A).rank = A.rank := by
  sorry

lemma Matrix.rank_swapRows_eq {R m n} [CommRing R] [Fintype n] [DecidableEq m]
    (A : Matrix m n R) (i j : m) :
    (Matrix.swapRows i j A).rank = A.rank := by
  sorry

lemma Matrix.rank_rowSwap_eq {R m n} [CommRing R] [Fintype n] [DecidableEq m]
    (A : Matrix m n R) (i j : m) :
    (Matrix.rowSwap i j A).rank = A.rank := by
  sorry