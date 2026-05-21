import Mathlib

lemma LinearMap.trace_blockMatrix_upperTriangular
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LT n]
    (U N : Matrix n n R)
    (hN : (∀ i j, i < j → N i j = 0) ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by
  classical
  -- First use linearity of the matrix trace: trace (U + N) = trace U + trace N
  have h_add : (U + N).trace = U.trace + N.trace := by
    simpa using Matrix.trace_add U N
  -- Show that the trace of N is zero, using that all diagonal entries are zero
  have hNtrace : N.trace = 0 := by
    -- `Matrix.trace` is the sum of diagonal entries; `hN.2` says each is zero
    simp [Matrix.trace, hN.2]
  -- Conclude
  calc
    (U + N).trace = U.trace + N.trace := h_add
    _ = U.trace + 0 := by simpa [hNtrace]
    _ = U.trace := by simp