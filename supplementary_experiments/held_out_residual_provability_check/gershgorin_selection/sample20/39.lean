import Mathlib

lemma matrix_hasEigenvalue_of_det_sub_eq_zero
    {K n} [Field K] [DecidableEq n] [Fintype n]
    (A : Matrix n n K) (μ : K)
    (hμ : (A - μ • (1 : Matrix n n K)).det = 0) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  rw [Module.End.hasEigenvalue_iff, Module.End.eigenspace_def]
  have hdet : LinearMap.det (Matrix.toLin' (A - μ • (1 : Matrix n n K))) = 0 := by
    simpa [LinearMap.det_toLin'] using hμ
  have hker : LinearMap.ker (Matrix.toLin' (A - μ • (1 : Matrix n n K))) ≠ ⊥ := by
    exact bot_lt_iff_ne_bot.mp (LinearMap.bot_lt_ker_of_det_eq_zero hdet)
  simpa [Matrix.toLin'_one]
    using hker
