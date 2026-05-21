import Mathlib

-- Conjugation over an RCLike type
lemma rclike_conj_add {K : Type*} [RCLike K] (z w : K) :
    star (z + w) = star z + star w := by
  -- Use the star ring endomorphism and its additivity
  simpa using (starRingEnd K).map_add z w

-- Conjugation over ℂ using the star operation
lemma complex_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  -- Specialize the RCLike lemma to K = ℂ
  simpa using (rclike_conj_add (z) (w) : star (z + w) = star z + star w)

-- Conjugation over ℂ viewed as an IsROrC type (ℂ has an IsROrC instance)
lemma complex_isROrC_conj_add (z w : ℂ) :
    star (z + w) = star z + star w := by
  -- Reuse the previous complex lemma
  simpa using complex_conj_add z w
